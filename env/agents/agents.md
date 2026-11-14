# Coding Guidelines

Always read ./general-coding-guidelines.md before contributing.

## Language Specific Guidelines

- TypeScript: ./typescript-coding-guidelines.md
- Rust: ./rust-coding-guidelines.md

## Browser Guidelines

- **Attach to my existing, signed-in company Chrome profile. Do not launch a separate browser/profile.** Fresh automation profiles do not work with company authentication.
- With Chrome DevTools MCP, use `--autoConnect` to attach to running Chrome. The default MCP configuration launches a separate profile and is NOT acceptable.
- Never fall back to temporary, isolated, incognito, headless, Chrome for Testing, Playwright/Puppeteer-managed, or other fresh profiles unless I explicitly request one. Do not copy profiles/cookies or disable company security policies to work around authentication.
- If attachment fails, **stop and ask me** to enable remote debugging at `chrome://inspect/#remote-debugging` in my intended Chrome profile and approve the connection. Do not restart or kill my browser.
- If multiple profiles are running, confirm the attached profile is my intended company profile before proceeding; `--autoConnect` uses Chrome's default profile.
