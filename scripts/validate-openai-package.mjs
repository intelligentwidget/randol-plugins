import assert from "node:assert/strict";
import { readFileSync, statSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "../plugins/randol-design");
const manifest = JSON.parse(readFileSync(path.join(root, ".codex-plugin/plugin.json"), "utf8"));
const server = JSON.parse(readFileSync(path.join(root, ".mcp.json"), "utf8")).mcpServers.randol;
const auth = server.extensions["com.openai"].auth;
assert.equal(auth.type, "oauth");
assert.equal(auth.client.mode, "provided");
assert.equal(auth.client.clientId, server.oauth.clientId);
assert.equal(auth.client.tokenEndpointAuthMethod, "none");
for (const url of [server.url, auth.authorizationUrl, auth.tokenUrl, manifest.interface.websiteURL,
  manifest.interface.supportURL, manifest.interface.privacyPolicyURL, manifest.interface.termsOfServiceURL]) {
  assert.equal(new URL(url).protocol, "https:");
}
assert.ok(manifest.interface.capabilities.length);
for (const name of ["displayName", "shortDescription"]) assert.ok(manifest.interface[name].length <= 30);
for (const imagePath of [manifest.interface.logo, manifest.interface.composerIcon]) {
  assert.ok(imagePath.startsWith("./"));
  const image = readFileSync(path.join(root, imagePath));
  assert.equal(image.subarray(0, 8).toString("hex"), "89504e470d0a1a0a");
  const width = image.readUInt32BE(16);
  assert.equal(width, image.readUInt32BE(20));
  assert.ok(width >= 48 && width <= 4096 && image.length <= 5 * 1024 * 1024);
}
assert.ok(statSync(path.join(root, "skills/randol-design-review/SKILL.md")).isFile());
assert.ok(statSync(path.join(root, "skills/randol-authoring/SKILL.md")).isFile());
console.log("OpenAI package metadata, OAuth configuration, and icons validated.");
