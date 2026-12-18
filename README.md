# Randol plugins

<table>
  <tr>
    <td align="center"><img src="plugins/randol-design/assets/randol.png" width="48" alt=""><br><strong>Randol MCP</strong></td>
    <td align="center">←</td>
    <td align="center"><img src="assets/assistants/claude.svg" width="32" height="32" alt=""><br>Claude</td>
    <td align="center"><img src="assets/assistants/codex.svg" width="32" height="32" alt=""><br>Codex</td>
    <td align="center"><img src="assets/assistants/chatgpt.svg" width="32" height="32" alt=""><br>ChatGPT</td>
    <td align="center"><img src="assets/assistants/github-copilot.svg" width="32" height="32" alt=""><br>GitHub Copilot</td>
    <td align="center"><img src="assets/assistants/hermes.svg" width="32" height="32" alt=""><br>Hermes Agent</td>
  </tr>
</table>

The **Randol** plugin connects AI assistants to Randol MCP. Install from GitHub, then sign in with your Randol account to access your workspace.

For OpenAI marketplace packaging and submission preparation, see [the submission guide](docs/openai-submission.md).

## Codex

```sh
codex plugin marketplace add intelligentwidget/randol-plugins
codex plugin add randol-design@randol
codex mcp login randol
```

In the desktop app, open **Plugins**, switch to the **Randol** marketplace, and select **Randol**. If prompted, use **Connect** to sign in. Start a new session after installing and connecting.

For a direct MCP connection, have Codex register its OAuth client with Randol:

```sh
codex mcp add randol --url https://service.randol.io/platform/design-mcp/mcp --oauth-client-registration dcr
```

To sign in again on a direct connection, run `codex mcp login randol --oauth-client-registration dcr`.

## Claude Code

```sh
claude plugin marketplace add intelligentwidget/randol-plugins
claude plugin install randol-design@randol
```

Start a new Claude Code session. Use `/mcp` to connect the Randol server shown for the installed plugin. Run `claude plugin list` to check the install.

To connect without the plugin, let Claude Code identify itself automatically:

```sh
claude mcp add --transport http randol https://service.randol.io/platform/design-mcp/mcp
claude mcp login randol
```

### Install from a local checkout

If marketplace registration cannot clone the repository or move its checkout into the cache, run `git clone https://github.com/intelligentwidget/randol-plugins.git`. From the parent of the clone, use `codex plugin marketplace add ./randol-plugins` or `claude plugin marketplace add ./randol-plugins`, then run the same install command above. Run `git pull` in the clone to pick up marketplace updates.

## ChatGPT web

In ChatGPT, open **Plugins → Add custom MCP server**, name it **Randol**, and use the server URL below. Select **OAuth → Dynamic Client Registration (DCR)** when the connection uses the approved callback `https://chatgpt.com/connector_platform_oauth_redirect`. If ChatGPT shows a different callback, ask Randol support to confirm that exact URL before using DCR. For a connection that asks for a predefined client, use the [preconfigured OAuth client](#preconfigured-oauth-client). Create and install the plugin in your workspace or as a personal plugin, subject to workspace permissions.

Workspace admins can also import the repository at **Admin → Plugins → Add → Import marketplace**. Use `https://github.com/intelligentwidget/randol-plugins` as the source and leave Path empty. If the imported package is marked **Desktop only**, use the custom MCP server connection in ChatGPT on the web.

## Claude web, Desktop, and Cowork

Under **Customize → Connectors**, add a custom web connector for the server URL below. Choose **OAuth → Use Claude’s published identity** (CIMD). You can also choose **Automatic registration** (DCR). In a managed workspace, the organization owner or an authorized admin adds the connector first. Members then select **Connect** to sign in with their own Randol accounts.

## Hermes Agent

On a computer with Hermes Desktop and PowerShell, clone this repository and run this from its root:

```powershell
./hermes/Get-InstallLink.ps1 -Open
```

Review the prefilled remote MCP configuration, confirm, then authorize the connection in Hermes. The installer configures the public Randol OAuth client for you. For the CLI, merge the following entry into `~/.hermes/config.yaml` and use the [preconfigured OAuth client](#preconfigured-oauth-client):

```yaml
mcp_servers:
  randol:
    url: https://service.randol.io/platform/design-mcp/mcp
    auth: oauth
    oauth:
      client_id: "<RANDOL_PUBLIC_CLIENT_ID>"
```

Run `hermes mcp login randol`, then open a fresh session or reload MCP.

## Connection details

| Setting | Value |
|---|---|
| Streamable HTTP URL | `https://service.randol.io/platform/design-mcp/mcp` |
| Issuer | `https://service.randol.io/platform/design-mcp` |

## Preconfigured OAuth client

For Hermes CLI, Copilot Global in VS Code, and hosts that require a predefined public OAuth client, use `e270ff06-cd29-4843-a488-7393c680f0bf` as the client ID. Leave the client secret blank. The Randol plugin already includes this setting.

Existing connections can keep using their saved client credentials.

## Verify the connection

Start a fresh session after signing in. Ask **“Use Randol to call `app_search` and list the Apps I can access in my workspace.”** Verify the tool ran and its results match the intended tenant. An empty workspace is a valid result if the tool succeeded.

Use the `randol-design-review` skill to inspect and validate designs. For implementation, ask the assistant to use `randol-authoring` and describe the change you want to make. It can act as a specialist or coordinate as the Architect using the Randol tools available to your session. Randol enforces workspace access server-side. If the access token expires, sign in again and resume the assignment.
