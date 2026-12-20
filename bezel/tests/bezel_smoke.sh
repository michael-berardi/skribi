#!/usr/bin/env bash
# Run from any directory. Only the disposable working directory receives note writes.
set -euo pipefail
cd "$(dirname "$0")/../.."
export PATH="$HOME/.local/bin:$PATH"
export BEZEL_HOME="${BEZEL_HOME:-$HOME/dev/bezel}"
bin=/tmp/skribi-bezel
png=/tmp/skribi-bezel.png
for path in "$bin" "$png"; do
  if [[ -e $path || -L $path ]]; then
    echo "Refusing to replace $path" >&2
    exit 1
  fi
done
work=$(mktemp -d /tmp/skribi-smoke.XXXXXX)
trap 'rm -f "$bin" "$png"; rm -rf "$work"' EXIT
mkdir "$work/vault"

python3 - "$HOME/.local/bin/bezel" "$bin" <<'PY'
import subprocess, sys, time
start = time.monotonic_ns()
subprocess.run([sys.argv[1], 'build', '--release', '-o', sys.argv[2], 'bezel'], check=True)
elapsed = time.monotonic_ns() - start
print(f'Build time: {elapsed // 1_000_000_000}.{elapsed % 1_000_000_000:09d} s')
PY
strip "$bin"
if [[ $(uname -s) == Darwin ]] && ! codesign --verify "$bin" 2>/dev/null; then
  codesign -fs - "$bin"
fi
echo "Stripped binary: $(wc -c < "$bin" | tr -d ' ') bytes"

(
  cd "$work"
  "$bin" --headless --eval '
    await window.ready;
    const ping = await window.bezel.invoke("ping", {note:21});
    const info = await window.bezel.invoke("app.info", {});
    const heading = document.querySelector("article h1");
    const chapters = document.querySelectorAll("article h2");
    return {
      url:location.href, title:document.title, pong:ping.pong, echo:ping.echo.note,
      app:info.name, heading:heading?.textContent, visible:heading?.offsetHeight > 0,
      chapters:chapters.length, toc:document.querySelectorAll("#toc button").length,
      bold:document.querySelector("article strong")?.textContent,
      error:document.querySelector("#error").textContent
    };
  ' --screenshot "$png" --auto-exit-ms 15000 > render.json

  printf '%s\n' '---' 'status: Inbox' 'custom: retained' '---' '# First' '## One' 'Original' > vault/A.md
  printf '# Second\n' > vault/B.md
  cp vault/A.md expected.md
  printf '\n### Two\n**Edited** <img src=x>\n' >> expected.md
  "$bin" --headless --eval '
    await window.ready;
    const find = id => document.getElementById(id);
    const filter = find("filter");
    filter.value = "B";
    filter.dispatchEvent(new Event("input"));
    const filtered = find("files").textContent;
    find("edit").click();
    const field = find("editor");
    field.value += "\n### Two\n**Edited** <img src=x>\n";
    field.dispatchEvent(new Event("input"));
    const preview = document.querySelector("article strong")?.textContent;
    find("save").click();
    for (let i=0; i<200 && (field.readOnly || find("hash").disabled); i++)
      await new Promise(resolve => setTimeout(resolve, 20));
    const path = "vault/A.md";
    const saved = await window.bezel.invoke("fs.read", {path});
    const hash = await window.bezel.invoke("crypto.sha256", {text:saved});
    const matches = find("hash").title.endsWith(hash);
    await window.bezel.invoke("fs.write", {path, content:"# External"});
    field.value += "local";
    field.dispatchEvent(new Event("input"));
    find("save").click();
    for (let i=0; i<200 && field.readOnly; i++) await new Promise(resolve => setTimeout(resolve,20));
    const stale = find("error").textContent.includes("changed on disk") &&
      await window.bezel.invoke("fs.read", {path}) === "# External";
    return {filtered, preview, saved, hash, matches, stale,
      safe:!document.querySelector("article img"), chapters:find("toc").children.length};
  ' --auto-exit-ms 15000 > edit.json
)

python3 - "$work" "$png" <<'PY'
import hashlib, json, pathlib, struct, sys, zlib
work = pathlib.Path(sys.argv[1])
render = json.loads((work / 'render.json').read_text())
print('Render:', render)
if render != dict(url='bezel://app/index.html', title='Skribi', pong=True, echo=21,
                  app='Skribi', heading='Meditations', visible=True, chapters=5,
                  toc=6, bold='1.', error=''):
    raise SystemExit('Render or IPC check failed')
png = pathlib.Path(sys.argv[2]).read_bytes()
if len(png) <= 1024 or not png.startswith(b'\x89PNG\r\n\x1a\n'):
    raise SystemExit('Missing PNG signature or screenshot too small')
offset = 8
chunks = []
while offset < len(png):
    length, kind = struct.unpack_from('>I4s', png, offset)
    end = offset + 8 + length
    if zlib.crc32(png[offset+4:end]) != struct.unpack_from('>I', png, end)[0]:
        raise SystemExit('Bad PNG chunk checksum')
    chunks.append(kind)
    offset = end + 4
if chunks[0] != b'IHDR' or chunks[-1] != b'IEND' or b'IDAT' not in chunks:
    raise SystemExit('Invalid PNG structure')
width, height = struct.unpack_from('>II', png, 16)
print(f'Screenshot: {width} × {height}, {len(png)} bytes')
expected = (work / 'expected.md').read_bytes()
edit = json.loads((work / 'edit.json').read_text())
if edit != dict(filtered='B', preview='Edited', saved=expected.decode(),
                hash=hashlib.sha256(expected).hexdigest(), matches=True,
                stale=True, safe=True, chapters=3):
    raise SystemExit(f'Edit check failed: {edit}')
print('PASS: vault search, live Markdown, safe text, save, SHA-256, stale-write check')
PY
