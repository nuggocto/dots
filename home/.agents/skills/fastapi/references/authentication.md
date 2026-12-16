# Authentication and settings

## Identity and authorization

- Follow the service's established identity provider and authentication flow.
  For signed JWTs, verify the expected algorithm, signature, issuer, audience,
  expiration, and applicable time claims. Handle key rotation. Signing alone
  does not hide the payload.
- Use dependencies to establish identity. Enforce tenant membership, ownership,
  and operation-specific permissions against server-owned data. Never take
  a caller-supplied tenant or object ID as proof of access.
- Use 401 with the appropriate `WWW-Authenticate` challenge for missing or
  invalid credentials and 403 for denied access by an authenticated caller,
  subject to the service's resource-disclosure policy.
- For local password storage, use a maintained Argon2id implementation.
  Bound expensive work, rate-limit attempts, return generic login errors,
  and define token lifetime, refresh, and revocation behavior.
- Protect cookie-authenticated writes against CSRF. CORS controls browser
  access to responses; it does not authorize requests. Restrict credentialed
  origins, methods, and headers explicitly. Verify WebSocket origins separately.

## Settings and secrets

Validate settings at startup. Match `pydantic-settings` to the installed version.
Make precedence explicit across constructor values, environment variables,
local dotenv files, and mounted secrets. Test the prefixes, aliases, and nested
values the deployment actually supplies. Fail startup if required settings
are missing.

Use the deployment's secret store or mounted secrets. `SecretStr` masks common
display paths but does not protect stored values. Exclude credentials, cookies,
settings dumps, and sensitive claims from logs, traces, and OpenAPI examples.

## Checks

For a changed permission, exercise an allowed caller and a caller denied by
that policy. Include cross-tenant or wrong-owner access when applicable.
For changes to credential handling, check the relevant missing, expired,
or invalid credential path and verify that error responses disclose no secrets.
