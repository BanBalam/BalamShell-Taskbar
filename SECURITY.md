# Security Policy

## Supported Versions

Security fixes apply to the latest commit on `main` and the latest published release of Balam Shell.

## Reporting a Vulnerability

If you discover a security issue (such as command injection, privilege boundary bypass, update integrity flaw, or credential exposure), please report it privately through GitHub Security Advisories on this repository instead of opening a public issue.

Include:
- Steps to reproduce and affected Windows build
- Relevant file paths or subsystem (tray proxy, updater, clipboard stash, WinHTTP, etc.)
- Expected vs observed impact

## Security Boundaries

- Balam Shell runs at standard user integrity (never elevated). It cannot control or terminate elevated (Administrator) processes due to Windows UIPI.
- Network requests (`WinHTTP`) enforce HTTPS only with bounded timeouts and response sizes.
- Auto-updates are disabled by default (`updates = false`), restrict downloads to `BanBalam/BalamShell-Taskbar` GitHub Releases over HTTPS, and verify exact SHA-256 digests before swapping binaries.
- Clipboard history skips entries marked as secret by password managers and restricts clickable links to `http://` and `https://`.
