---
description: Hacker-eye security audit. Use for auth, admin surfaces, APIs, error paths and any user-input boundary.
---

# adversarial-security — think like the attacker, review like a senior

> Auto-used by @reviewer on every review. Paranoia here is correctness.

## 1. No security-by-obscurity (BLOCKER if violated)

Hiding `/admin`, leaking paths in `robots.txt`, or parking an unauthed
panel on `admin.yoursite.com` is NOT security: bots scan common paths
around the clock, subdomains surface in public Certificate Transparency
logs, and `robots.txt` is readable by anyone. Every sensitive route needs
real controls: strong auth (+ 2FA where it matters), RBAC, and rate
limiting. No exceptions.

## 2. AI-blindspot checklist (check every review)

- **IDOR**: user A swapping user B's ID in an API call — verify ownership
  server-side on every object access.
- **Validation only on the frontend**: re-validate everything server-side;
  client checks are UX, not security.
- **Exposed secrets**: `.env` in repo, keys in client bundles, tokens in
  logs or error responses. Redact + cap error detail (500 chars max).
- **N+1 queries**: list endpoints that fan out per row — batch or paginate.
- **Race conditions**: payments, bookings, counters — lock or transact,
  never read-then-write blindly.
- **CORS/CSRF**: restrictive origins, tokens on mutations, never `*` with
  credentials.
- **Injection**: unescaped user input into HTML/SQL/shell/prompts (XSS,
  SQLi, command injection) — parameterize and escape at the boundary.

## 3. Error handling (adversarial rule)

Error messages are read by attackers. One neutral message per failure
class; never distinguish "exists" vs "denied" vs "invalid" in ways that
leak data. Wrap every error path: redact secrets, truncate, return a
structured code — never a stack trace.

## 4. Verification

Grep for secret patterns (`sk-`, `AKIA`, `xox`, `BEGIN PRIVATE`, tokens in
tests), trace each error path to its rendered output, confirm redaction +
truncation, and prove the failure test asserts safe output (HTTP 200 +
structured error, no leak).
