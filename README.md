# Randol plugins

Private pilot marketplace for **Randol Design**. Request read access to this repository to install from GitHub. Connect using your own Randol account in a tenant you can use for testing.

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

If marketplace registration cannot clone the private repository or move its checkout into the cache, clone it with your authenticated Git client. From the parent of the clone, use `codex plugin marketplace add ./randol-plugins` or `claude plugin marketplace add ./randol-plugins`, then run the same install command above. Run `git pull` in the clone to pick up marketplace updates.

## ChatGPT web

In ChatGPT, open **Plugins → Add custom MCP server**. Use **Randol Design** as the name and the server URL and public OAuth client ID below. Choose OAuth with static client credentials and leave the secret empty for the public client. Create and install the plugin in the pilot workspace or as a personal plugin, subject to workspace permissions.

Workspace admins can also import the repository at **Admin → Plugins → Add → Import marketplace**. Use `https://github.com/intelligentwidget/randol-plugins` as the source and leave Path empty. If the imported package is marked **Desktop only**, use the custom MCP server connection for the web pilot.

## Claude web, Desktop, and Cowork

Under **Customize → Connectors**, add a custom web connector for the same URL. Choose OAuth and **Use your own OAuth client**, then enter the public OAuth client ID. In a managed workspace, the workspace owner or an authorized admin adds the connector first. Testers then select **Connect** to sign in.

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
      client_id: f4062a71-7352-4799-86fb-05bd76a2f3b3
```

Run `hermes mcp login randol-design`, then open a fresh session or reload MCP.

## Connection details

| Setting | Value |
|---|---|
| Streamable HTTP URL | `https://service.randol.io/platform/design-mcp/mcp` |
| Public OAuth client ID | `f4062a71-7352-4799-86fb-05bd76a2f3b3` |
| Issuer | `https://service.randol.io/platform/design-mcp` |
| Token endpoint client authentication | `none` |

Use the callback displayed by the hosted client when validating its OAuth settings with the Randol authorization server. The callback from Randol back to the client is separate from the B2C callback into Randol.

## Pilot acceptance check

Start a fresh session after signing in. Ask **“Use Randol Design to call `app_search` and list the Apps I can access in my Randol workspace.”** Verify the tool ran and its results match the intended tenant. An empty workspace is a valid result if the tool succeeded. Record the client version, whether installation and sign-in succeeded, and whether reconnecting after token expiry requires another sign-in. Keep tokens and authorization URLs out of pilot notes.

The pilot skill uses read-only tools. The connected server can advertise additional tools, and Randol enforces access server-side. DesignMCP currently advertises refresh support, while the implementation only exchanges authorization codes. Expect to reauthenticate on expiry until refresh is implemented.
