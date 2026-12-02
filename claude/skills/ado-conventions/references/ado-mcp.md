# Working through the Azure DevOps MCP server

Checked against Microsoft's official server, `@azure-devops/mcp` **2.11.1**,
with the `core`, `work`, `work-items` and `search` tool groups loaded. Tool
names below are without the client's prefix (in Claude Code they show up as
`mcp__<server-name>__<tool>`). Each step also says in plain words what it
does, so another MCP server or the `az boards` CLI can do the same.

Always pass `project` (from `company.md`), so the server doesn't prompt for one.

**Hosted server (untested).** Microsoft also runs a hosted Azure DevOps MCP
server at `https://mcp.dev.azure.com/{organization}`, signing in with
Microsoft Entra ID, which is what claude.ai would use. Nothing here has been
tested against it, and its tool names and parameters may differ. When you
are connected to it, follow the plain-words description of each step below
and pick the matching tool from the server's own tool list.

## Add a comment

**Tool:** `wit_work_item_comment_write` with `action: "add"`, `workItemId`
and `text` (Markdown by default). Use it to add information to an existing
item without changing its fields.

## Create an item

**Tool:** `wit_work_item_write` with `action: "create"`, `workItemType`
(`"Epic"`, `"Feature"`, `"User Story"`) and `fields`: a list of
`{ name, value, format? }`.

```json
{
  "action": "create",
  "project": "<project>",
  "workItemType": "User Story",
  "fields": [
    { "name": "System.Title", "value": "Customer can attach a receipt to a dispute" },
    { "name": "System.Description", "value": "As a **business customer** I want …", "format": "Markdown" },
    { "name": "Microsoft.VSTS.Common.AcceptanceCriteria", "value": "- [ ] PDF and JPG can be attached", "format": "Markdown" },
    { "name": "Microsoft.VSTS.Scheduling.StoryPoints", "value": "3" },
    { "name": "Microsoft.VSTS.Common.ValueArea", "value": "Business" },
    { "name": "Microsoft.VSTS.Common.Priority", "value": "2" },
    { "name": "System.AreaPath", "value": "<area path>" }
  ]
}
```

- All values are strings, numbers included.
- Send **Description** and **Acceptance Criteria** with `"format": "Markdown"`.
  ADO stores them as native Markdown (the response shows
  `multilineFieldsFormat: markdown`), so there's no need to convert to HTML.
  Treat Markdown as one-way: don't later send the same field as HTML.
- Don't use raw `<` or `>` in text. They are stored as `&lt;` and `&gt;`.
  Write "under 5 days", not "< 5 days".
- The response holds the new `id` and the web link in `_links.html.href`.

**Don't use `action: "add_child"` for Stories.** It can only set title,
description, area and iteration, so Acceptance Criteria, Story Points and
Value Area would be missing. Create the item and link it instead.

## Link a child to its parent

**Tool:** `wit_work_item_link_write` with `action: "link"`. `id` is the
**child**, `linkToId` the **parent**, `type: "parent"`. Several links can go in
one call.

```json
{
  "action": "link",
  "project": "<project>",
  "updates": [
    { "id": 694, "linkToId": 693, "type": "parent" },
    { "id": 693, "linkToId": 692, "type": "parent" }
  ]
}
```

For a *Related* link between two separate items, use the same call with
`type: "related"`.

Afterwards the child has `System.Parent` set. An item can have only one
parent. To move it, remove the old link first (`action: "unlink"`, `id`,
`type: "parent"`).

## Update fields

**Tool:** `wit_work_item_write` with `action: "update"`, `id`, and `updates`
as JSON Patch operations, such as
`{ "op": "add", "path": "/fields/System.Title", "value": "…" }`. When you
change something you just read, put a `{ "op": "test", "path": "/rev",
"value": <rev> }` operation first, so the update fails if someone else changed
the item in between.

## Read items

**Tool:** `wit_work_item` with `action: "get"` and `id` (add
`expand: "Relations"` to see parent and children), or `action: "get_batch"`
with `ids` and an optional `fields` list.

To check which fields a type has in a new organization, use `action:
"get_type"` with `workItemType`.

## Search recipe (finding parents and overlaps)

Use both routes, because each misses things the other finds:

1. **Full-text search:** `search_workitem` with `searchText`,
   `project: ["<project>"]` and `workItemType: ["Epic", "Feature", "User
   Story"]`. Run **one search per key word** (or word stem), not one search
   with several words: multi-word searches often return nothing. Items created
   in the last few minutes are not indexed yet.
2. **WIQL:** `wit_query` with `action: "wiql"`, for example:

   ```sql
   SELECT [System.Id] FROM WorkItems
   WHERE [System.TeamProject] = @project
     AND [System.WorkItemType] IN ('Epic', 'Feature', 'User Story')
     AND [System.State] <> 'Removed'
     AND ([System.Title] CONTAINS WORDS 'invoice'
          OR [System.Description] CONTAINS WORDS 'invoice')
   ```

   This finds new items right away, but `CONTAINS WORDS` matches whole words
   only ("faktura" doesn't find "fakturor"). For each key concept, OR together
   its common word forms (singular, plural, definite, compounds such as
   "fakturatvist") in **both** Title and Description. It returns **IDs
   only**: fetch them with `wit_work_item` `get_batch` and
   `fields: ["System.WorkItemType", "System.Title", "System.State",
   "System.Parent"]`.

Before choosing an item as parent, or deciding it is the same thing, read
its Description (`get` with the item's `id`), not just its title.

Include User Stories in the search: an idea that "should be a Feature" often
already exists as a pile of Stories.

## Other operations

- Iterations for a project or team: `work` with `action: "list_iterations"`
  or `"list_team_iterations"`.
- A team's default area and iteration: `work` with
  `action: "get_team_settings"`.
- Teams in a project: `core_list_project_teams`.
