# OpenAI plugin submission

This guide prepares the Randol plugin for an OpenAI submission. The submission, reviewer credentials, test evidence, and video are supplied by the publisher.

## Build the package

From the repository root, run:

```powershell
node scripts/validate-openai-package.mjs
./scripts/package-openai.ps1
```

The archive is `dist/randol-design-openai.zip`. The script refuses to overwrite an existing archive; remove the previous archive before rebuilding. The package includes the Codex manifest, MCP configuration, icons, and bundled skill. Do not include reviewer credentials in the archive.

The configured support link is the public GitHub issue tracker. The privacy and terms links point to the existing Randol website pages. Before submission, review and update their scope: at the time this guide was written, the privacy page describes website visits, the website assistant, and inquiries, while the terms describe the website and public demo. They should accurately cover Design MCP and its handling of user and workspace data.

## Verify the domain

1. Obtain the domain-verification challenge from the OpenAI submission portal. Check that the existing challenge URL is not already in use before replacing it.
2. Deploy the website change that adds `/.well-known/openai-apps-challenge`.
3. Set the GitHub Actions `production` environment variable `OPENAI_APPS_CHALLENGE_TOKEN` for `randol-website` to the exact challenge value, then redeploy the website.
4. Confirm `https://randol.io/.well-known/openai-apps-challenge` returns the exact challenge value as plain text. An unset token returns 404.

## OAuth and server readiness

The package uses the public Design MCP OAuth client and the hosted MCP server. The server changes in `service-randol-platform` add the OpenAI callback `https://chatgpt.com/connector_platform_oauth_redirect` and advertise authorization response issuer identification (RFC 9207). Deploy those changes before testing the submission. Check the actual callback shown in the OpenAI portal: if it differs, register that exact callback in the server configuration before testing. Existing Claude hosted and loopback callbacks remain supported.

Design MCP currently does not issue refresh tokens. Clients must sign in again when their access expires. The public endpoint exposes the complete Design MCP tool set, including changes to artifacts; the bundled review skill does not limit those tools. Audit the emitted tool descriptions and read-only, destructive, and open-world annotations for the full tool set against the current OpenAI guidelines before submission.

A local protocol-metadata inspection on 13 December 2026 found 291 tools: 157 without an explicit read-only hint, 128 without a destructive hint, and 276 without an open-world hint. These counts overlap. They include SDK defaults and do not establish the correct classifications; each operation needs a semantic review.

Provide OpenAI with a dedicated test account and any setup instructions they require. Prepare the requested positive and negative test cases and demonstration video. Test sign-in, tenant selection, authorized and unauthorized access, and representative read and write operations against the deployed service.
