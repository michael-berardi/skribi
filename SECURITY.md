# Security policy

## Supported versions

Security fixes are provided for the latest published Skribi release.

## Report a vulnerability

Do not open a public issue for an undisclosed vulnerability. Use GitHub’s private vulnerability reporting for this repository. Include the affected version, operating system, reproduction steps, impact, and any proof-of-concept files needed to reproduce the issue.

You should receive an acknowledgment within five business days. Please allow time for a fix and coordinated disclosure before publishing details.

## Security boundaries

Skribi is a local app. It does not provide access control, encryption, backup or malware scanning.

A note is untrusted input: its text is shown as text, and HTML or scripts in it are never run. The window may only call the
commands listed in `bezel/bezel.toml`, and Bezel keeps file access inside the `vault` folder, also through symbolic links and
`..`. The window's content security policy lets it load nothing from the network.
