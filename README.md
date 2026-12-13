# Randol plugins

The Randol plugin marketplace includes **Randol Design**, which connects AI assistants to Randol DesignMCP. Install from GitHub, then sign in with your Randol account to access your workspace.

## Codex

```sh
codex plugin marketplace add intelligentwidget/randol-plugins
codex plugin add randol-design@randol
codex mcp login randol-design
```

In the desktop app, open **Plugins**, switch to the **Randol** marketplace, and select **Randol Design**. If prompted, use **Connect** to sign in. Start a new session after installing and connecting.

## Claude Code

```sh
claude plugin marketplace add intelligentwidget/randol-plugins
claude plugin install randol-design@randol
```

Start a new Claude Code session. Use `/mcp` to connect the Randol server shown for the installed plugin. Run `claude plugin list` to check the install.

### Install from a local checkout

If marketplace registration cannot clone the repository or move its checkout into the cache, run `git clone https://github.com/intelligentwidget/randol-plugins.git`. From the parent of the clone, use `codex plugin marketplace add ./randol-plugins` or `claude plugin marketplace add ./randol-plugins`, then run the same install command above. Run `git pull` in the clone to pick up marketplace updates.

## ChatGPT web

In ChatGPT, open **Plugins → Add custom MCP server**. Use **Randol Design** as the name and the server URL and public OAuth client ID below. Choose OAuth with static client credentials and leave the secret empty for the public client. Create and install the plugin in your workspace or as a personal plugin, subject to workspace permissions.

Workspace admins can also import the repository at **Admin → Plugins → Add → Import marketplace**. Use `https://github.com/intelligentwidget/randol-plugins` as the source and leave Path empty. If the imported package is marked **Desktop only**, use the custom MCP server connection in ChatGPT on the web.

## Claude web, Desktop, and Cowork

Under **Customize → Connectors**, add a custom web connector for the same URL. Choose OAuth and **Use your own OAuth client**, then enter the public OAuth client ID. In a managed workspace, the workspace owner or an authorized admin adds the connector first. Members then select **Connect** to sign in.

## Hermes Agent

On a computer with Hermes Desktop and PowerShell, clone this repository and run this from its root:

```powershell
./hermes/Get-InstallLink.ps1 -Open
```

Review the prefilled remote MCP configuration, confirm, then authorize the connection in Hermes. For the CLI, merge the following entry into `~/.hermes/config.yaml`:

```yaml
mcp_servers:
  randol-design:
    url: https://service.randol.io/platform/design-mcp/mcp
    auth: oauth
    oauth:
      client_id: e270ff06-cd29-4843-a488-7393c680f0bf
```

Run `hermes mcp login randol-design`, then open a fresh session or reload MCP.

## Connection details

| Setting | Value |
|---|---|
| Streamable HTTP URL | `https://service.randol.io/platform/design-mcp/mcp` |
| Public OAuth client ID | `e270ff06-cd29-4843-a488-7393c680f0bf` |
| Issuer | `https://service.randol.io/platform/design-mcp` |
| Token endpoint client authentication | `none` |

Use the callback displayed by the hosted client when validating its OAuth settings with the Randol authorization server. The callback from Randol back to the client is separate from the External ID callback into Randol.

The public client ID above is for the Randol authorization server. Randol uses a separate External ID application for sign-in; clients do not need its ID or secret.

## Verify the connection

Start a fresh session after signing in. Ask **“Use Randol Design to call `app_search` and list the Apps I can access in my Randol workspace.”** Verify the tool ran and its results match the intended tenant. An empty workspace is a valid result if the tool succeeded.

Use the `randol-design-review` skill to inspect and validate designs. For implementation, ask the assistant to use `randol-authoring` and describe the change you want to make. It can act as a specialist or coordinate as the Architect using the Randol tools available to your session. Randol enforces workspace access server-side. If the access token expires, sign in again and resume the assignment.
