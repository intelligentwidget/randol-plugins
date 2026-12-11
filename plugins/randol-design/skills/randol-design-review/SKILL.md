---
name: randol-design-review
description: List or review saved Randol Apps, Views, and Flow definitions, or validate a proposed Flow definition without saving it. Use when asked to inspect a Randol workspace or review a design in a Randol ChangeSet.
---

# Review a Randol design

1. Use the connected Randol DesignMCP tools. If sign-in is required, ask the user to connect their Randol account in the host and select the intended tenant when prompted.
2. For an App inventory, call `app_search` with the available filters. Report the visible Apps and mention if the result is paginated.
3. For an artifact review, prefer the ChangeSet the user named. Resolve its ID with `changeset_search` or `changeset_get`. If none was named, use `changeset_get_latest` and report which ChangeSet you used. Pass its exact ID for tool calls that accept it.
4. For an App View, resolve the App and View IDs before calling `app_view_get`. For a Flow, use `flow_search_definitions` and then `flow_get_definition_content`. Read only the artifacts needed for the question.
5. To check a proposed Flow edit, call `flow_validate_definition_content` and report the resulting validation messages with the relevant artifact and ChangeSet. Keep review and validation read-only.
