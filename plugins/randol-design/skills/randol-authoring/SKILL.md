---
name: randol-authoring
description: Implement requested changes in Randol Domain Services, Apps, Flows, and templates using Randol MCP. Use the relevant designer role for a focused change or the Architect role when the work spans several areas.
---

# Author solutions in Randol

Use the connected Randol MCP tools to carry out the requested edits and verify the saved results. Choose the active tenant, resolve the exact target and ChangeSet, and read the relevant Randol DSL guidance if the host supports MCP resources. Use the corresponding designer prompt when available. For cross-area work, use `designer-assistant-architect` and `randol://dsl/architect` when available to order changes by dependency and coordinate through the tools this session exposes.

- **Domain Services** use `domain_context_search` and `domain_operation_search` to resolve the context and operations. Use domain tools for schemas and contracts, `codegen_domain_instruct` for shared business rules, and `codegen_operation_instruct` or `codegen_application_instruct` for application behavior. Follow the returned CodeGen session and read back the affected state.
- **Apps and Flows** load `randol://dsl/apps` or `randol://dsl/flows` when available. Locate the saved artifact, use the available authoring and validation tools, and verify the saved version. For templates, use the Content tools and validate placeholders and input schemas.
- **Deployments** verify the exact environment and published version and use the deployment tools when authorized. Check the release plan before reporting the result.

If authentication expires, ask the user to reconnect Randol MCP and resume from the last verified step. Send the user to the Portal when the specific action requires an interactive step or is unavailable through the connected tools. Report persisted changes, versions, and any remaining blockers.
