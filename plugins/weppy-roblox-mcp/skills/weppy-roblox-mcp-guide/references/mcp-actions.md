# WEPPY Roblox MCP Action Reference

<!-- AUTO-GENERATED from tool-codegen/tools.yaml and tool-codegen/tools/*.yaml. DO NOT EDIT. -->

Use this reference for exact MCP tool/action names, tiers, routes, aliases, and parameters. Public marketing copy must not reuse this raw action dump.

## Tool: `query_instances`

Query Roblox instances: get, children, find child/descendant, wait for child, class info, search by name/class. [PRO] file_tree, project_structure, descendants, ancestors, search by property/tag.

### `query_instances.get`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to query (e.g., "game.Workspace.Part"). Used by: get, children, find_child, find_descendant, wait_for_child, descendants, ancestors.
- Optional params:
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for resolving duplicate-named path targets. Used by: get, children, descendants, ancestors.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for resolving duplicate-named path targets. Used by: get, children, descendants, ancestors.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.children`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to query (e.g., "game.Workspace.Part"). Used by: get, children, find_child, find_descendant, wait_for_child, descendants, ancestors.
- Optional params:
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for resolving duplicate-named path targets. Used by: get, children, descendants, ancestors.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for resolving duplicate-named path targets. Used by: get, children, descendants, ancestors.
  - `recursive` - boolean - If true, returns all descendants instead of just immediate children. Used by: children. Default: false.
  - `maxDepth` - number - Maximum depth for recursive traversal. Used by: children (default: 10), file_tree (default: 5).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.find_child`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to query (e.g., "game.Workspace.Part"). Used by: get, children, find_child, find_descendant, wait_for_child, descendants, ancestors.
  - `childName` - string - Name of the child instance to find. Used by: find_child, wait_for_child.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.find_descendant`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to query (e.g., "game.Workspace.Part"). Used by: get, children, find_child, find_descendant, wait_for_child, descendants, ancestors.
  - `descendantName` - string - Name of the descendant instance to find. Used by: find_descendant.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.wait_for_child`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to query (e.g., "game.Workspace.Part"). Used by: get, children, find_child, find_descendant, wait_for_child, descendants, ancestors.
  - `childName` - string - Name of the child instance to find. Used by: find_child, wait_for_child.
- Optional params:
  - `timeout` - number - Maximum time to wait in seconds. Used by: wait_for_child. Default: 5. Maximum: 30.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.class_info`

- Tier: `basic`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `className` - string - Roblox class name. Used by: find_child/find_descendant (optional filter), class_info (required), search_class (required).
- Optional params:
  - `propertyNames` - array<string> - Optional property names to inspect for type and documented access. Used by: class_info.
  - `usageContext` - "player_avatar_joints" - Optional Roblox usage context for compatibility guidance. Used by: class_info.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.search_name`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `query` -> `pattern`
- Required params:
  - `query` - string - Search pattern for name search (supports * and ? wildcards). Used by: search_name.
- Optional params:
  - `root` - string - Root path to search/scan from. Used by: search_name, search_class, search_property, search_tag, file_tree, project_structure. Default: "game".
  - `caseSensitive` - boolean - Case-sensitive name search. Used by: search_name. Default: false.
  - `maxResults` - number - Maximum results to return. Used by: search_name, search_class, search_property, search_tag, descendants. Default: 100.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.search_class`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `className` - string - Roblox class name. Used by: find_child/find_descendant (optional filter), class_info (required), search_class (required).
- Optional params:
  - `root` - string - Root path to search/scan from. Used by: search_name, search_class, search_property, search_tag, file_tree, project_structure. Default: "game".
  - `includeSubclasses` - boolean - Include subclasses in class search (e.g., BasePart finds Part, MeshPart). Used by: search_class. Default: true.
  - `maxResults` - number - Maximum results to return. Used by: search_name, search_class, search_property, search_tag, descendants. Default: 100.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.search_property`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `root` -> `rootPath`
- Required params:
  - `propertyName` - string - [PRO] Property name to search by. Used by: search_property.
- Optional params:
  - `root` - string - Root path to search/scan from. Used by: search_name, search_class, search_property, search_tag, file_tree, project_structure. Default: "game".
  - `propertyValue` - unknown - [PRO] Property value to match. Used by: search_property.
  - `maxResults` - number - Maximum results to return. Used by: search_name, search_class, search_property, search_tag, descendants. Default: 100.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.search_tag`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `root` -> `rootPath`
- Required params:
  - `tag` - string - [PRO] Tag string to search by (case-sensitive). Used by: search_tag.
- Optional params:
  - `root` - string - Root path to search/scan from. Used by: search_name, search_class, search_property, search_tag, file_tree, project_structure. Default: "game".
  - `maxResults` - number - Maximum results to return. Used by: search_name, search_class, search_property, search_tag, descendants. Default: 100.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.file_tree`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `maxDepth` - number - Maximum depth for recursive traversal. Used by: children (default: 10), file_tree (default: 5).
  - `root` - string - Root path to search/scan from. Used by: search_name, search_class, search_property, search_tag, file_tree, project_structure. Default: "game".
  - `includeServices` - boolean - [PRO] Include Roblox services when root is "game". Used by: file_tree. Default: true.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.project_structure`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `root` -> `rootPath`
- Required params: none
- Optional params:
  - `root` - string - Root path to search/scan from. Used by: search_name, search_class, search_property, search_tag, file_tree, project_structure. Default: "game".
  - `depth` - number - [PRO] Maximum depth for project structure traversal. Used by: project_structure. Default: 3.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.descendants`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to query (e.g., "game.Workspace.Part"). Used by: get, children, find_child, find_descendant, wait_for_child, descendants, ancestors.
- Optional params:
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for resolving duplicate-named path targets. Used by: get, children, descendants, ancestors.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for resolving duplicate-named path targets. Used by: get, children, descendants, ancestors.
  - `maxResults` - number - Maximum results to return. Used by: search_name, search_class, search_property, search_tag, descendants. Default: 100.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `query_instances.ancestors`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to query (e.g., "game.Workspace.Part"). Used by: get, children, find_child, find_descendant, wait_for_child, descendants, ancestors.
- Optional params:
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for resolving duplicate-named path targets. Used by: get, children, descendants, ancestors.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for resolving duplicate-named path targets. Used by: get, children, descendants, ancestors.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `mutate_instances`

Create, delete, clone, move, rename, or pivot instances. [PRO] create_tree, mass_create, mass_delete, mass_duplicate, smart_duplicate, scatter.

### `mutate_instances.create`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `className` - string - Roblox class name (e.g., Part, Script, Folder). Used by: create, create_with_props.
  - `parent` - string - Parent path for new instance. Used by: create, create_with_props.
- Optional params:
  - `name` - string - Name for the instance. Used by: create (optional), create_with_props (required).
  - `properties` - object - Properties to set on the instance. Supports Vector3, Color3, CFrame, UDim2, Enum types. Used by: create (optional), create_with_props (required).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.create_with_props`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `className` - string - Roblox class name (e.g., Part, Script, Folder). Used by: create, create_with_props.
  - `parent` - string - Parent path for new instance. Used by: create, create_with_props.
  - `name` - string - Name for the instance. Used by: create (optional), create_with_props (required).
  - `properties` - object - Properties to set on the instance. Supports Vector3, Color3, CFrame, UDim2, Enum types. Used by: create (optional), create_with_props (required).
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.delete`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to operate on. Used by: delete, clone (as sourcePath), move, rename, pivot, smart_duplicate.
- Optional params:
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.clone`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `path` -> `sourcePath`
- Required params:
  - `sourcePath` - string - Source instance path to clone from. Used by: clone. Alternative to path.
- Optional params:
  - `path` - string - Instance path to operate on. Used by: delete, clone (as sourcePath), move, rename, pivot, smart_duplicate.
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `targetParent` - string - Target parent for cloned/duplicated instances. Used by: clone, mass_duplicate, smart_duplicate.
  - `newName` - string - New name for instance. Used by: rename (required), clone (optional).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.move`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to operate on. Used by: delete, clone (as sourcePath), move, rename, pivot, smart_duplicate.
  - `newParent` - string - New parent path to move instance to. Used by: move.
- Optional params:
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.rename`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to operate on. Used by: delete, clone (as sourcePath), move, rename, pivot, smart_duplicate.
  - `newName` - string - New name for instance. Used by: rename (required), clone (optional).
- Optional params:
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.pivot`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to operate on. Used by: delete, clone (as sourcePath), move, rename, pivot, smart_duplicate.
- Optional params:
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `position` - object - Target position as Vector3 {x, y, z}. Used by: pivot.
  - `cframe` - array<number> - Target CFrame as 12-number array [x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22]. Used by: pivot.
  - `offset` - object - Relative offset to move by (ignores position/cframe). Used by: pivot, smart_duplicate.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.create_tree`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `parent` - string - Parent path for new instance. Used by: create, create_with_props.
  - `tree` - object - [PRO] Instance tree specification for hierarchical creation. Used by: create_tree.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.mass_create`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `instances` - array<object> - [PRO] Array of instance specifications for batch creation. Used by: mass_create. Each item: {className, name, parentPath, properties?}.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.mass_delete`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `paths` - array<string> - [PRO] Array of instance paths. Used by: mass_delete, mass_duplicate.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.mass_duplicate`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `paths` - array<string> - [PRO] Array of instance paths. Used by: mass_delete, mass_duplicate.
- Optional params:
  - `targetParent` - string - Target parent for cloned/duplicated instances. Used by: clone, mass_duplicate, smart_duplicate.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.smart_duplicate`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `spacing` -> `offset`
- Required params:
  - `path` - string - Instance path to operate on. Used by: delete, clone (as sourcePath), move, rename, pivot, smart_duplicate.
  - `offset` - object - Relative offset to move by (ignores position/cframe). Used by: pivot, smart_duplicate.
- Optional params:
  - `sessionDebugId` - string - Optional same Studio/plugin session debug identity for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `siblingIndex` - number - Optional 1-based same-name sibling index fallback for verifying a duplicate-named target. Used by: delete, clone, move, rename, pivot, smart_duplicate.
  - `targetParent` - string - Target parent for cloned/duplicated instances. Used by: clone, mass_duplicate, smart_duplicate.
  - `count` - number - [PRO] Number of copies to create. Used by: smart_duplicate, scatter.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `mutate_instances.scatter`

clone template instances onto natural ground positions in a region: ray-snapped to the surface, slope and water filters, yaw rotation and scale jitter, minimum spacing, deterministic seed, grouped under one Folder.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `templatePaths` - array<string> - Template instance paths to clone. Used by: scatter. Multiple templates are picked uniformly at random.
  - `region` - object - Placement region {min, max} in world studs (XZ used for sampling, Y bounds the ground raycast). Used by: scatter.
  - `count` - number - [PRO] Number of copies to create. Used by: smart_duplicate, scatter.
- Optional params:
  - `seed` - number - Deterministic placement seed. Used by: scatter.
  - `maxSlope` - number - Maximum ground slope in degrees for placement. Used by: scatter. Default: 30.
  - `avoidWater` - boolean - Skip points whose ground is Water. Used by: scatter. Default: true.
  - `alignToNormal` - boolean - Align instances to the surface normal (yaw jitter always applies). Used by: scatter. Default: false.
  - `scaleJitter` - object - Uniform scale jitter range. Used by: scatter. Default: {min: 0.85, max: 1.25}.
  - `minSpacing` - number - Minimum distance between placements in studs. Used by: scatter.
  - `parentName` - string - Folder name that groups the results. Used by: scatter. Default: WeppyScatter_<seed>.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_properties`

Get/set properties, attributes, and tags on instances. [PRO] set_calculated, set_relative, mass_set, mass_get, modify_children.

### `manage_properties.get`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `property` - string - Property name (e.g., "Size", "Position", "Anchored"). Used by: get, set.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.set`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `property` - string - Property name (e.g., "Size", "Position", "Anchored"). Used by: get, set.
  - `value` - unknown - Value to set. Supports primitives, Vector3 {x,y,z}, Color3 {r,g,b} (0-255), CFrame (12-number array), UDim2 {xScale,xOffset,yScale,yOffset}, Enum strings. Used by: set, set_attr, set_relative.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.get_all`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
- Optional params:
  - `includeReadOnly` - boolean - Include read-only properties. Used by: get_all. Default: false.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.set_multiple`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `properties` - object - Dictionary of property names to values. Used by: set_multiple.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.get_attr`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `attribute` - string - Attribute name. Used by: get_attr, set_attr, delete_attr.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.set_attr`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `value` - unknown - Value to set. Supports primitives, Vector3 {x,y,z}, Color3 {r,g,b} (0-255), CFrame (12-number array), UDim2 {xScale,xOffset,yScale,yOffset}, Enum strings. Used by: set, set_attr, set_relative.
  - `attribute` - string - Attribute name. Used by: get_attr, set_attr, delete_attr.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.get_all_attrs`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.delete_attr`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `attribute` - string - Attribute name. Used by: get_attr, set_attr, delete_attr.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.add_tag`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `tag` - string - Tag string (case-sensitive). Used by: add_tag, remove_tag, check_tag.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.remove_tag`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `tag` - string - Tag string (case-sensitive). Used by: add_tag, remove_tag, check_tag.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.check_tag`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `tag` - string - Tag string (case-sensitive). Used by: add_tag, remove_tag, check_tag.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.get_tags`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.get_tagged`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `tagName` -> `tag`
  - `root` -> `rootPath`
- Required params:
  - `tagName` - string - Tag to search for. Used by: get_tagged.
- Optional params:
  - `root` - string - Root path to filter get_tagged results. Used by: get_tagged.
  - `maxResults` - number - Maximum results for get_tagged. Default: 100.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.set_calculated`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `expression` - string - [PRO] Mathematical expression to evaluate. Used by: set_calculated. Example: "baseValue * multiplier".
  - `propertyName` - string - [PRO] Property name for mass operations or set_calculated/set_relative. Used by: mass_set, mass_get, set_calculated, set_relative, modify_children.
- Optional params:
  - `variables` - object - [PRO] Variable name to value/path mapping. Used by: set_calculated. Example: {"baseValue": "workspace.Config.BaseValue", "multiplier": 2}.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.set_relative`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `amount` -> `value`
- Required params:
  - `path` - string - Instance path. Used by: get, set, get_all, set_multiple, get_attr, set_attr, get_all_attrs, delete_attr, add_tag, remove_tag, check_tag, get_tags, set_calculated, set_relative.
  - `operation` - "add" | "subtract" | "multiply" | "divide" - [PRO] Mathematical operation for relative property change. Used by: set_relative.
  - `propertyName` - string - [PRO] Property name for mass operations or set_calculated/set_relative. Used by: mass_set, mass_get, set_calculated, set_relative, modify_children.
- Optional params:
  - `value` - unknown - Value to set. Supports primitives, Vector3 {x,y,z}, Color3 {r,g,b} (0-255), CFrame (12-number array), UDim2 {xScale,xOffset,yScale,yOffset}, Enum strings. Used by: set, set_attr, set_relative.
  - `amount` - unknown - [PRO] Value for relative operation. Can be number, Vector3, etc. Used by: set_relative. Alias for value in set_relative context.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.mass_set`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `paths` - array<string> - [PRO] Array of instance paths for bulk operations. Used by: mass_set, mass_get.
  - `propertyName` - string - [PRO] Property name for mass operations or set_calculated/set_relative. Used by: mass_set, mass_get, set_calculated, set_relative, modify_children.
  - `propertyValue` - unknown - [PRO] Property value for mass_set and modify_children.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.mass_get`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `paths` - array<string> - [PRO] Array of instance paths for bulk operations. Used by: mass_set, mass_get.
  - `propertyName` - string - [PRO] Property name for mass operations or set_calculated/set_relative. Used by: mass_set, mass_get, set_calculated, set_relative, modify_children.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_properties.modify_children`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `parentPath` - string - [PRO] Parent path whose children will be modified. Used by: modify_children.
- Optional params:
  - `modifications` - object - [PRO] Properties to set on children. Used by: modify_children. Contains propertyName, propertyValue, filter, recursive.
  - `propertyName` - string - [PRO] Property name for mass operations or set_calculated/set_relative. Used by: mass_set, mass_get, set_calculated, set_relative, modify_children.
  - `propertyValue` - unknown - [PRO] Property value for mass_set and modify_children.
  - `filter` - string - [PRO] Class name filter for modify_children.
  - `recursive` - boolean - [PRO] Modify all descendants, not just immediate children. Used by: modify_children. Default: false.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_scripts`

Manage script source code: read, write, create, delete, edit lines, search, and validate Luau syntax. [PRO] replace across scripts.

### `manage_scripts.get_source`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
- Optional params:
  - `startLine` - number - Starting line number, 1-based inclusive. Used by: get_source (paired with endLine), edit_replace, edit_delete. get_source requires an integer.
  - `endLine` - number - Ending line number, 1-based inclusive. Used by: get_source (paired with startLine), edit_replace, edit_delete. get_source requires an integer.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.set_source`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
  - `source` - string - Script source code. Used by: set_source (required), create (optional initial source), validate (one of source or path is required).
- Optional params:
  - `sourceIntent` - object - Scope of an edit to a registered source. Use a reviewed placement from manage_sources.preview; specify place or shared scope.
  - `validate` - boolean - Requests full validation details when Dashboard script write validation is enabled. Used by: set_source, edit_replace, edit_insert, edit_delete.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.create`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `scriptType` - "Script" | "LocalScript" | "ModuleScript" - Type of script to create. Used by: create.
  - `parent` - string - Parent path for new script. Used by: create.
- Optional params:
  - `source` - string - Script source code. Used by: set_source (required), create (optional initial source), validate (one of source or path is required).
  - `name` - string - Name for new script. Used by: create.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.delete`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.edit_replace`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `newLines` -> `newContent`
- Required params:
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
  - `startLine` - number - Starting line number, 1-based inclusive. Used by: get_source (paired with endLine), edit_replace, edit_delete. get_source requires an integer.
  - `endLine` - number - Ending line number, 1-based inclusive. Used by: get_source (paired with startLine), edit_replace, edit_delete. get_source requires an integer.
  - `newLines` - string - New content to replace specified lines. Used by: edit_replace. Can be multi-line.
- Optional params:
  - `sourceIntent` - object - Scope of an edit to a registered source. Use a reviewed placement from manage_sources.preview; specify place or shared scope.
  - `validate` - boolean - Requests full validation details when Dashboard script write validation is enabled. Used by: set_source, edit_replace, edit_insert, edit_delete.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.edit_insert`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `lines` -> `content`
- Required params:
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
  - `afterLine` - number - Line number after which to insert. Used by: edit_insert. Use 0 to insert at beginning.
  - `content` - string - Content to insert. Used by: edit_insert. Can be multi-line.
- Optional params:
  - `sourceIntent` - object - Scope of an edit to a registered source. Use a reviewed placement from manage_sources.preview; specify place or shared scope.
  - `lines` - string - Content to insert after afterLine. Used by: edit_insert. Can be multi-line. Alias for content.
  - `validate` - boolean - Requests full validation details when Dashboard script write validation is enabled. Used by: set_source, edit_replace, edit_insert, edit_delete.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.edit_delete`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
  - `startLine` - number - Starting line number, 1-based inclusive. Used by: get_source (paired with endLine), edit_replace, edit_delete. get_source requires an integer.
  - `endLine` - number - Ending line number, 1-based inclusive. Used by: get_source (paired with startLine), edit_replace, edit_delete. get_source requires an integer.
- Optional params:
  - `sourceIntent` - object - Scope of an edit to a registered source. Use a reviewed placement from manage_sources.preview; specify place or shared scope.
  - `validate` - boolean - Requests full validation details when Dashboard script write validation is enabled. Used by: set_source, edit_replace, edit_insert, edit_delete.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.search`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
  - `pattern` - string - Search pattern (plain text or Lua pattern). Used by: search, replace.
- Optional params:
  - `caseSensitive` - boolean - Case-sensitive search. Used by: search. Default: false.
  - `wholeWord` - boolean - Match whole words only. Used by: search. Default: false.
  - `usePattern` - boolean - Treat pattern as Lua pattern instead of plain text. Used by: search, replace. Default: false.
  - `maxResults` - number - Maximum results to return. Used by: search. Default: 100.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.replace`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `pattern` -> `searchPattern`
- Required params:
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
  - `pattern` - string - Search pattern (plain text or Lua pattern). Used by: search, replace.
  - `replacement` - string - [PRO] Replacement text. Used by: replace.
- Optional params:
  - `usePattern` - boolean - Treat pattern as Lua pattern instead of plain text. Used by: search, replace. Default: false.
  - `dryRun` - boolean - [PRO] Show what would be replaced without making changes. Used by: replace. Default: false.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.get_dependencies`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_scripts.validate`

validate raw Luau source or an existing Script path without starting a playtest.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `source` - string - Script source code. Used by: set_source (required), create (optional initial source), validate (one of source or path is required).
  - `usageContext` - "player_avatar_joints" - Optional Roblox usage context for guidance alongside syntax diagnostics. Used by: validate.
  - `path` - string - Path to the script instance. Used by: get_source, set_source, delete, edit_replace, edit_insert, edit_delete, search, get_dependencies, replace, validate.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_ui`

Create, refine, inspect and verify editable Roblox in-game UI. Read `weppy://ui-studio/guide` for the Build game UI workflow and supported evidence; `weppy://ui-studio/tokens` offers optional visual examples and `weppy://ui-studio/functional-rules` defines advisory checks and official platform guidance. Distinguish first creation, quality improvement, narrow editing and review-only, then choose presentation independently from screen job. Compose around player decisions: meaningful values, objects, states and actions should lead the hierarchy. A missing game concept does not select an app skin or a default genre. In improvement, preserve behavior/data and explicit layout choices, but allow justified changes to size and allocation rather than adding a skin to a faulty hierarchy. Honor requested or established art. Before building a new UI tree, check for a callable image generator and local output. Generate authorized new art when available. If unavailable, inspect plausible WEPPY Asset Store image previews per equipment item (store_download with preview:true), fetch matching originals (preview:false), apply them and verify in Studio. For each native fallback report the missing candidate, observed mismatch or failed operation. With store access, use store_list then store_resolve to inspect relevant component trees, slots and ports before choosing the layout, including when using generated images. Keep values, fills and actions native and editable, connect actual game data, and inspect the rendered screen at gameplay size. These are design recommendations, not style quotas or new prerequisites. `design_brief` optionally inspects Studio context and returns candidate brief patches; create_tree/update may omit briefId. Do not dump enum lists or require every brief field. An explicitly supplied empty, unknown, expired or unreadable briefId fails before mutation: resolve it or explicitly omit it instead of silently discarding it. Keep accepted brief_id, design_contract and advisory Layout Plan context through related calls; explicit user/projectContext evidence wins. Existing-UI review cannot infer runtime absence from empty StarterGui: follow runtime_review_required with a structured Play Client PlayerGui snapshot and saved runtimeEvidenceRef. Saved Designs are Place-scoped appearance evidence, not complete screens or verified readiness. Optional editGuard protects property-only identity/value expectations; inspect actual edit_outcome and changed_properties. agentCapabilities declares provider-neutral image generation capability, review and local output, not authorization. Always present an early asset recommendation for new UI or visual improvement, including the role, reason and source or production route. Let the user decide whether to apply it, honor an existing choice or delegation, and use the available evidence even if there are no candidates or no brief. Proceed within existing authorization. manage_assets.search requires approved intent. External screenshot search, concept/part generation and Roblox upload follow their actual user-authorized scopes; reuse granted permission and keep a supported assetless fallback. Preview and calling-agent visualReview (`recompose`, `refine`, `approved`) are optional. Mutation success, visual judgment, functional_safe and readiness are distinct; disclose skipped coverage, with responsive evidence required only when responsive_requirement says required. Keep observed platform_ui, official platform_guidance and AI interpretation separate. Review-only does not authorize mutation; findings do not authorize overriding user placement or disabling camera/default controls. Modal focus does not authorize pausing the simulation. Missing platform geometry remains unavailable; rectangle overlap alone does not prove blocked input. priority_high is reserved for observed functional visual failures; style-only findings stay medium/low.

### `manage_ui.store_list`

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params: none

### `manage_ui.store_resolve`

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `releaseId` - string - Pinned WEPPY Asset Store release ID returned by store_list.
  - `itemIds` - array<string> - One or more distinct item IDs from the selected release to resolve together.
- Optional params:
  - `overrides` - array<object> - Optional slot choices. Supply exactly one of catalogItemId or projectImage=true per owner itemId and slotId.

### `manage_ui.store_download`

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `releaseId` - string - Pinned WEPPY Asset Store release ID returned by store_list.
  - `itemId` - string - Item ID in the selected Asset Store release.
- Optional params:
  - `preview` - boolean - store_download: return the preview PNG as an MCP image. Omit or set false to import the original into the selected Place Asset Library.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.design_brief`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `brief` - object - Complete or partial design_brief object. Used by: design_brief (optional; partial allowed).
  - `projectContext` - object - Optional project-specific design evidence used by design_brief. Explicit user and experience evidence determines recommendations; WEPPY does not infer a subject preset.
  - `agentCapabilities` - object - Optional provider-neutral capability declaration from the calling agent after it inspects callable tools and output channels. Do not infer these values from a model or client name. Used by: design_brief.
  - `runtimeEvidenceRef` - object - Reference to one saved structured Playtest snapshot_gui step. The Bridge validates its Place, Studio target, client, and observation identity before use. Used by: design_brief, check.
  - `designRef` - object - Optional saved appearance reference for design_brief. Reads this exact current revision without saving; explicit projectContext fields override it. Keep saved_design as the original. For this task use effective_visual_tokens when present, honoring explicit choices.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.create_tree`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `tree` - object - Declarative UI tree JSON. The root must be ScreenGui. Schema: {className: string, name?: string, parent?: string, properties?: {...}, layoutMetadata?: {...}, viewportPreview?: {sourcePath: string, minAspectRatio?: number}, children?: Tree[]} Omit parent to use StarterGui. className is limited to supported Roblox GUI classes: ScreenGui/Frame/TextLabel/TextButton/ImageLabel/ImageButton/ScrollingFrame/TextBox/UIListLayout/UIGridLayout/UIPadding/UICorner/UIStroke/UIAspectRatioConstraint/UIGradient/UITextSizeConstraint/UISizeConstraint/UIScale/UIFlexItem/UIShadow/UIPageLayout/UITableLayout/CanvasGroup/UIDragDetector/ViewportFrame. In Edit mode, use ViewportFrame below a ScreenGui in StarterGui. Its viewportPreview clones one existing static Model or supported BasePart from Workspace, ReplicatedStorage, or ServerStorage. Omit viewportPreview for an empty frame. minAspectRatio is the narrowest planned width/height (default 1, range 0.25–4). UI Studio owns the camera and world; declare only UI decorations or constraints as ViewportFrame children. Default in-game structure for HUD, button, toast, card, and most menu surfaces: ScreenGui > Frame(BackgroundTransparency=1) > visible UI elements. For a modal that dims the entire game view, use separate create_tree calls. Put a full-size non-interactive Frame under a ScreenGui with ScreenInsets=Enum.ScreenInsets.None and a DisplayOrder below the dialog. Use ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets for the dialog and its controls. Tie both roots to the same open state in the project. layoutMetadata is optional semantic evidence. When surfaceRole / placementBand / surfaceMode / decisionSource are provided, the plugin preserves them as WeppySurfaceRole / WeppyPlacementBand / WeppySurfaceMode / WeppyDecisionSource attributes. Existing allowed values: surfaceRole uses the neutral roles listed in weppy://ui-studio/guide; placementBand is top_left | top_right | top_center | side_left | side_right | bottom_center | lower_center | edge_contextual | center | target_relative | custom; surfaceMode is transparent_group | individual_chrome | bounded_group | shared_surface | backdrop; decisionSource is explicit_user | project_evidence | existing_ui | weppy_fallback. Omit optional metadata when its value is unknown instead of inventing enum names. placementBand=custom describes a project-specific placement; metadata does not set Position or force a layout. Property value encoding: Use {xScale, xOffset, yScale, yOffset} for UDim2, {scale, offset} for UDim, {r, g, b} for Color3, {x,y}/{x,y,z} for Vector2/Vector3, and the item name string for Enum values.
- Optional params:
  - `briefId` - string - Optional saved brief identifier returned by design_brief. Used by: create_tree/update/preview/check. Omit when unnecessary. For create_tree/update, an explicitly supplied invalid or expired reference fails before mutation; resolve it or explicitly omit it.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.update`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `targetPath` - string - Path to existing UI instance. Both `StarterGui.MyGui` and `game.StarterGui.MyGui` are accepted. Used by: update, delete (required).
  - `changes` - object - Partial update specification: {properties?: {...}, addChildren?: Tree[], removeChildren?: [string], viewportPreview?: {...}} properties contains key/value pairs compatible with Instance property assignment. Values follow the Property value encoding documented by tree. For a managed ViewportFrame, set or clear viewportPreview separately from the other update fields.
- Optional params:
  - `briefId` - string - Optional saved brief identifier returned by design_brief. Used by: create_tree/update/preview/check. Omit when unnecessary. For create_tree/update, an explicitly supplied invalid or expired reference fails before mutation; resolve it or explicitly omit it.
  - `editGuard` - object - Optional properties-only update guard. Read current target identity and values first. expectedProperties must include every changed property and each explicitly preserved property. Rejects stale identity/values, Name/Parent/Source and structural changes. Reports actual residual changed_properties and edit_outcome; does not guarantee whole-request or script-side-effect rollback.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.delete`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `targetPath` - string - Path to existing UI instance. Both `StarterGui.MyGui` and `game.StarterGui.MyGui` are accepted. Used by: update, delete (required).
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.preview`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `targetPath` - string - Path to existing UI instance. Both `StarterGui.MyGui` and `game.StarterGui.MyGui` are accepted. Used by: update, delete (required).
  - `briefId` - string - Optional saved brief identifier returned by design_brief. Used by: create_tree/update/preview/check. Omit when unnecessary. For create_tree/update, an explicitly supplied invalid or expired reference fails before mutation; resolve it or explicitly omit it.
  - `viewportMode` - "current" | "selected_profiles" - Viewport review mode. selected_profiles uses profileIds from the accepted Design Contract. Used by: preview, check.
  - `profileIds` - array<string> - Selected Design Contract target profile IDs. Used by: preview, check.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.design_list`

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `limit` - number - design_list page size, 1–100 (default 50).
  - `offset` - number - design_list non-negative page offset (default 0).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.design_get`

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `designId` - string - Saved design ID in this Place. Required by design_get/design_delete; optional by design_save for an explicit revision update.
- Optional params:
  - `expectedRevision` - number - Positive expected current revision. Required for updating/deleting an existing saved design; optional for design_get. Older revisions are not archived for retrieval.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.design_save`

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `design` - object - Reusable appearance evidence to save only when the user requests remembering a design or updating the shared design. Do not copy screen_job, primary_action, exact layout, required_states, readiness or critic verdict. Current UI and historical screenshot sources must remain distinct; label inferred/missing fields.
  - `saveRequestId` - string - Stable unique request ID for one design_save intent. Reuse only when retrying the same content; do not generate a new ID for an uncertain retry.
- Optional params:
  - `designId` - string - Saved design ID in this Place. Required by design_get/design_delete; optional by design_save for an explicit revision update.
  - `expectedRevision` - number - Positive expected current revision. Required for updating/deleting an existing saved design; optional for design_get. Older revisions are not archived for retrieval.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.design_delete`

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `designId` - string - Saved design ID in this Place. Required by design_get/design_delete; optional by design_save for an explicit revision update.
  - `expectedRevision` - number - Positive expected current revision. Required for updating/deleting an existing saved design; optional for design_get. Older revisions are not archived for retrieval.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_ui.check`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `targetPath` - string - Path to existing UI instance. Both `StarterGui.MyGui` and `game.StarterGui.MyGui` are accepted. Used by: update, delete (required).
  - `briefId` - string - Optional saved brief identifier returned by design_brief. Used by: create_tree/update/preview/check. Omit when unnecessary. For create_tree/update, an explicitly supplied invalid or expired reference fails before mutation; resolve it or explicitly omit it.
  - `visualReview` - object - Optional provider-neutral visual review written by the calling agent after it inspects one saved manage_ui.preview screenshot. Findings are advisory only and never block UI changes. Used by: check.
  - `visualTokenReview` - object - Optional check of explicitly adopted role colors in one saved Edit preview from this Studio, Place and target. Compare captured properties only. Use the current local exception when applicable. Do not infer roles from names or default palettes. See weppy://ui-studio/guide.
  - `viewportMode` - "current" | "selected_profiles" - Viewport review mode. selected_profiles uses profileIds from the accepted Design Contract. Used by: preview, check.
  - `profileIds` - array<string> - Selected Design Contract target profile IDs. Used by: preview, check.
  - `observationMode` - "edit" | "runtime" - Selects Edit StarterGui or validated Play Client runtime evidence. runtime requires runtimeEvidenceRef. Used by: check.
  - `runtimeEvidenceRef` - object - Reference to one saved structured Playtest snapshot_gui step. The Bridge validates its Place, Studio target, client, and observation identity before use. Used by: design_brief, check.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_lighting`

[PRO] Configure environment: lighting, atmosphere, sky, terrain properties, time of day.

### `manage_lighting.lighting`

set Lighting service properties.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `properties` - object - Dictionary of properties to set. Used by: lighting, atmosphere, sky, terrain_props. Supports Color3 {r,g,b} (0-255), numbers, booleans, Enum strings.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_lighting.atmosphere`

set Atmosphere properties.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `properties` - object - Dictionary of properties to set. Used by: lighting, atmosphere, sky, terrain_props. Supports Color3 {r,g,b} (0-255), numbers, booleans, Enum strings.
  - `createIfMissing` - boolean - Create Atmosphere/Sky instance if missing. Used by: atmosphere, sky. Default: true.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_lighting.sky`

set Sky properties.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `properties` - object - Dictionary of properties to set. Used by: lighting, atmosphere, sky, terrain_props. Supports Color3 {r,g,b} (0-255), numbers, booleans, Enum strings.
  - `createIfMissing` - boolean - Create Atmosphere/Sky instance if missing. Used by: atmosphere, sky. Default: true.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_lighting.terrain_props`

set Terrain water/visual properties.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `properties` - object - Dictionary of properties to set. Used by: lighting, atmosphere, sky, terrain_props. Supports Color3 {r,g,b} (0-255), numbers, booleans, Enum strings.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_lighting.time`

set time of day.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `time` - string - Time string in "HH:MM:SS" format (e.g., "14:30:00"). Used by: time. Provide this OR clockTime.
  - `clockTime` - number - Numeric time in 24-hour format (e.g., 14.5 for 2:30 PM). Used by: time. Provide this OR time.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_lighting.mood`

apply a complete environment mood preset (Lighting, Atmosphere, Sky, ColorCorrection/Bloom/SunRays, Terrain water appearance) with optional per-property overrides. Idempotent: existing instances are updated, never duplicated.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `preset` - "sunny_day" | "golden_hour" | "sunset" | "dawn" | "night" | "moonlit_night" | "overcast" | "foggy" | "stormy" | "eerie" - Environment mood preset. Used by: mood. Applies Lighting + Atmosphere + Sky + post effects + Terrain water appearance in one call.
- Optional params:
  - `overrides` - object - Per-section property overrides applied on top of the preset. Used by: mood. Sections: lighting, atmosphere, sky, effects, water. Values follow the same conversion rules as the properties param.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_selection`

Get, set, or clear selection. [PRO] context, details, add/remove items, watch changes.

### `manage_selection.get`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_selection.set`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `paths` - array<string> - Array of instance paths. Used by: set (required), add (required), remove (required).
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_selection.clear`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_selection.cached`

- Tier: `basic`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `maxAge` - number - Maximum age of cached data in milliseconds. Used by: cached. Default: 30000. Set to 0 for any age.

### `manage_selection.context`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `includeSource` - boolean - [PRO] Include script source code. Used by: context. Default: true.
  - `includeProperties` - boolean - [PRO] Include all readable properties. Used by: context. Default: true.
  - `includeChildren` - boolean - [PRO] Include immediate children. Used by: context. Default: false.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_selection.details`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `maxDepth` - number - [PRO] Maximum depth for descendant tree traversal. Used by: details. Default: 1.
  - `includeAncestors` - boolean - [PRO] Include full ancestor chain. Used by: details. Default: false.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_selection.add`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `paths` - array<string> - Array of instance paths. Used by: set (required), add (required), remove (required).
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_selection.remove`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `paths` - array<string> - Array of instance paths. Used by: set (required), add (required), remove (required).
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_selection.watch`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_camera`

Camera operations: get info, focus on instance/position, suggest view, capture Edit-mode viewport screenshot (Edit mode only; not usable during playtest).

### `manage_camera.info`

get current camera position, rotation, FOV, viewport size.

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_camera.focus_path`

move camera to focus on instance by path.

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `path` - string - Instance path to focus on. Used by: focus_path (if not provided, focuses on selection), suggest (if not provided, uses selection).
  - `distance` - number - Distance from target in studs. Used by: focus_path, focus_position. Auto-calculated if not provided.
  - `duration` - number - Animation duration in seconds. Used by: focus_path, focus_position. Default: 0.5.
  - `offset` - object - Camera offset direction from target (normalized and scaled by distance). Used by: focus_path, focus_position. Default: {x:1, y:0.5, z:1}.
  - `respectAutoFocusSetting` - boolean - If true, only focus when plugin Auto Focus setting is enabled. Used by: focus_path, focus_position. Default: false.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_camera.focus_position`

move camera to focus on world position.

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `position` - object - World position to focus on as Vector3. Used by: focus_position (required).
- Optional params:
  - `distance` - number - Distance from target in studs. Used by: focus_path, focus_position. Auto-calculated if not provided.
  - `duration` - number - Animation duration in seconds. Used by: focus_path, focus_position. Default: 0.5.
  - `offset` - object - Camera offset direction from target (normalized and scaled by distance). Used by: focus_path, focus_position. Default: {x:1, y:0.5, z:1}.
  - `lookAt` - object - Point for camera to look at. Used by: focus_position.
  - `respectAutoFocusSetting` - boolean - If true, only focus when plugin Auto Focus setting is enabled. Used by: focus_path, focus_position. Default: false.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_camera.suggest`

get suggested camera view for a target.

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `path` -> `targetPath`
- Required params: none
- Optional params:
  - `path` - string - Instance path to focus on. Used by: focus_path (if not provided, focuses on selection), suggest (if not provided, uses selection).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_camera.screenshot`

**EDIT MODE ONLY — DO NOT call during an active playtest.** Captures the current Studio Edit-mode viewport as a PNG image (MCP image content). Pre-check: call manage_studio.play_status and only proceed when state == "edit". The handler will fail with a clear error if a playtest is running. Requires Studio Mesh/Image capability. In Studio, open File → Experience Settings → Security and enable "Allow Mesh / Image APIs". v1 does not support Play-mode capture because Roblox blocks converting CaptureService temporary contentId into EditableImage outside the edit DM plugin context (confirmed by Roblox engineers on devforum).

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_tween`

[PRO] Tween service: create, play, pause, cancel tweens for smooth animations.

### `manage_tween.create`

create a new tween with target properties.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path to tween. Used by: create (required).
- Optional params:
  - `tweenInfo` - object - Tween configuration. Used by: create.
  - `properties` - object - Target property values to tween to. Used by: create. Supports Vector3, Color3, numbers, etc.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_tween.play`

play a created tween.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `tweenId` - string - Tween identifier returned by create. Used by: play, pause, cancel.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_tween.pause`

pause a running tween.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `tweenId` - string - Tween identifier returned by create. Used by: play, pause, cancel.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_tween.cancel`

cancel a tween.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `tweenId` - string - Tween identifier returned by create. Used by: play, pause, cancel.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_audio`

[PRO] Audio management: play, stop, pause, resume sounds. Set audio listener.

### `manage_audio.play`

play a sound (creates Sound if needed).

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `path` - string - Path to the Sound instance or parent to create Sound in. Used by: play, stop, pause, resume.
  - `soundId` - string - Roblox sound asset ID (e.g., "rbxassetid://1234567"). Used by: play (if creating a new Sound).
  - `volume` - number - Sound volume (0-10). Used by: play. Default: 0.5.
  - `looped` - boolean - Whether the sound loops. Used by: play. Default: false.
  - `playbackSpeed` - number - Playback speed multiplier. Used by: play. Default: 1.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_audio.stop`

stop a playing sound.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `path` - string - Path to the Sound instance or parent to create Sound in. Used by: play, stop, pause, resume.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_audio.pause`

pause a playing sound.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `path` - string - Path to the Sound instance or parent to create Sound in. Used by: play, stop, pause, resume.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_audio.resume`

resume a paused sound.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `path` - string - Path to the Sound instance or parent to create Sound in. Used by: play, stop, pause, resume.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_audio.set_listener`

set the audio listener type/target.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `listenerType` - "Camera" | "CFrame" | "ObjectPosition" | "ObjectCFrame" - Listener type for SoundService. Used by: set_listener.
  - `listenerPath` - string - Instance path for ObjectPosition/ObjectCFrame listener type. Used by: set_listener.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_animation`

[PRO] Load, play, and stop animation tracks. Query playing tracks on a Humanoid or AnimationController.

### `manage_animation.load`

Load an animation on a Humanoid or AnimationController and return its trackId.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Path to the Humanoid, AnimationController, or Model containing one. Required for load and get_tracks. Play and stop select the track by trackId and ignore path.
  - `animationId` - string - Roblox animation asset ID (e.g., "rbxassetid://1234567"). Required for load.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_animation.play`

Play a loaded animation track by trackId.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `trackId` - string - Animation track identifier returned by load. Used by: play (required), stop (required).
- Optional params:
  - `path` - string - Path to the Humanoid, AnimationController, or Model containing one. Required for load and get_tracks. Play and stop select the track by trackId and ignore path.
  - `speed` - number - Playback speed multiplier. Used by: play. Default: 1.
  - `fadeTime` - number - Fade time in seconds when starting/stopping. Used by: play, stop. Default: 0.1.
  - `weight` - number - Animation weight (0-1) for blending. Used by: play. Default: 1.
  - `priority` - "Core" | "Idle" | "Movement" | "Action" | "Action2" | "Action3" | "Action4" - Accepted by play for compatibility. The current handler ignores this parameter and leaves the track priority unchanged.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_animation.stop`

Stop a loaded animation track by trackId.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `trackId` - string - Animation track identifier returned by load. Used by: play (required), stop (required).
- Optional params:
  - `path` - string - Path to the Humanoid, AnimationController, or Model containing one. Required for load and get_tracks. Play and stop select the track by trackId and ignore path.
  - `fadeTime` - number - Fade time in seconds when starting/stopping. Used by: play, stop. Default: 0.1.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_animation.get_tracks`

Query playing tracks on a Humanoid or AnimationController. Only tracks registered by WEPPY include a trackId.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Path to the Humanoid, AnimationController, or Model containing one. Required for load and get_tracks. Play and stop select the track by trackId and ignore path.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_physics`

[PRO] Manage collision groups and inspect collision geometry in Workspace or a specified WorldModel.

### `manage_physics.register_group`

register a collision group in Workspace or a specified independent WorldModel.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `groupName` - string - Collision group name. Used by: register_group (required).
- Optional params:
  - `worldRoot` - object - Optional collision-group target inside the selected Studio. Defaults to Workspace. A WorldModel that uses Workspace collision groups can be read here, with Workspace reported as the source. To change the shared groups, explicitly target Workspace.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_physics.set_collidable`

set and verify whether two registered groups can collide in Workspace or a specified independent WorldModel.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `group1` - string - First collision group name. Used by: set_collidable (required).
  - `group2` - string - Second collision group name. Used by: set_collidable (required).
  - `collidable` - boolean - Whether the two groups can collide. Used by: set_collidable (required).
- Optional params:
  - `worldRoot` - object - Optional collision-group target inside the selected Studio. Defaults to Workspace. A WorldModel that uses Workspace collision groups can be read here, with Workspace reported as the source. To change the shared groups, explicitly target Workspace.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_physics.get_groups`

list the selected world's registered collision groups and report the actual source world.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `worldRoot` - object - Optional collision-group target inside the selected Studio. Defaults to Workspace. A WorldModel that uses Workspace collision groups can be read here, with Workspace reported as the source. To change the shared groups, explicitly target Workspace.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_physics.audit_geometry`

Inspect collision settings of selected objects or sourcePath in Edit. Use worldRoot for an independent WorldModel. Optional rays observe one segment each. Optional collision property comparison reads two distinct parts. Turn on Collision fidelity in Studio Visualization Options before recording an overlay capture reference.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `worldRoot` - object - Optional collision-group target inside the selected Studio. Defaults to Workspace. A WorldModel that uses Workspace collision groups can be read here, with Workspace reported as the source. To change the shared groups, explicitly target Workspace.
  - `comparisonPath` - string - Path to a separate part of the same class and world. Requires sourcePath to identify one MeshPart or PartOperation. Compares CollisionFidelity and CollisionPrecision settings.
  - `geometryProbes` - array<object> - Optional rays against specific audited parts in the selected WorldRoot. Uses Default collision group and respects CanCollide.
  - `overlayEvidence` - object - Only supply after confirming the Studio native Collision fidelity overlay appears on the audited part in the referenced capture.
  - `sourcePath` - string - One unambiguous Studio instance path. Restricts the Edit diagnostic to that subtree.
  - `maxDescendants` - integer - Maximum descendants to visit, excluding scan roots. Default 2000.
  - `maxDepth` - integer - Maximum depth below a scan root. Default 16.
  - `maxResults` - integer - Maximum rows returned per evidence category. Default 30.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_effects`

[PRO] Particle effects: emit particles, clear all particles, toggle effect enabled state.

### `manage_effects.emit`

emit a burst of particles from a ParticleEmitter.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `path` - string - Path to the effect instance (ParticleEmitter, Beam, Trail) or parent containing effects. Used by: emit, clear, toggle.
  - `count` - number - Number of particles to emit in a burst. Used by: emit. Default: 16.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_effects.clear`

clear all particles from a ParticleEmitter or all emitters under an instance.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `path` - string - Path to the effect instance (ParticleEmitter, Beam, Trail) or parent containing effects. Used by: emit, clear, toggle.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_effects.toggle`

enable or disable a ParticleEmitter, Beam, Trail, or other effect.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `path` - string - Path to the effect instance (ParticleEmitter, Beam, Trail) or parent containing effects. Used by: emit, clear, toggle.
  - `enabled` - boolean - Enable or disable the effect. Used by: toggle.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_terrain`

[PRO] Terrain operations: fill shapes, clear regions, replace materials, manage colors, read/write voxels, generate procedural terrain, smooth terrain.

### `manage_terrain.fill_block`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `cframe` - object - Position and rotation for fill shapes. Used by: fill_block, fill_cylinder, fill_wedge.
  - `size` - object - Size in studs. Used by: fill_block, fill_wedge.
  - `material` - string - Terrain material name (e.g., Grass, Rock, Water, Sand, Slate, Concrete). Used by: fill_*, replace_material, colors_get, colors_set.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.fill_ball`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `center` - object - Center position as Vector3. Used by: fill_ball.
  - `radius` - number - Radius in studs. Used by: fill_ball, fill_cylinder.
  - `material` - string - Terrain material name (e.g., Grass, Rock, Water, Sand, Slate, Concrete). Used by: fill_*, replace_material, colors_get, colors_set.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.fill_cylinder`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `cframe` - object - Position and rotation for fill shapes. Used by: fill_block, fill_cylinder, fill_wedge.
  - `radius` - number - Radius in studs. Used by: fill_ball, fill_cylinder.
  - `height` - number - Height in studs. Used by: fill_cylinder.
  - `material` - string - Terrain material name (e.g., Grass, Rock, Water, Sand, Slate, Concrete). Used by: fill_*, replace_material, colors_get, colors_set.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.fill_wedge`

fill shapes with material. clear_region/clear_bounds: clear terrain. replace_material: swap materials in region. colors_get/colors_set: manage material colors. read_voxel: single voxel. read_voxels/write_voxels: bulk voxels. generate: procedural terrain. smooth: smooth terrain.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `cframe` - object - Position and rotation for fill shapes. Used by: fill_block, fill_cylinder, fill_wedge.
  - `size` - object - Size in studs. Used by: fill_block, fill_wedge.
  - `material` - string - Terrain material name (e.g., Grass, Rock, Water, Sand, Slate, Concrete). Used by: fill_*, replace_material, colors_get, colors_set.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.clear_region`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `region` - object - Rectangular region with min/max corners. Used by: clear_region, replace_material, read_voxels, write_voxels, generate, smooth.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.clear_bounds`

clear terrain.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `min` - object - Minimum corner for bounds-based clear. Used by: clear_bounds.
  - `max` - object - Maximum corner for bounds-based clear. Used by: clear_bounds.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.replace_material`

swap materials in region. colors_get/colors_set: manage material colors. read_voxel: single voxel. read_voxels/write_voxels: bulk voxels. generate: procedural terrain. smooth: smooth terrain.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `material` - string - Terrain material name (e.g., Grass, Rock, Water, Sand, Slate, Concrete). Used by: fill_*, replace_material, colors_get, colors_set.
  - `region` - object - Rectangular region with min/max corners. Used by: clear_region, replace_material, read_voxels, write_voxels, generate, smooth.
  - `sourceMaterial` - string - Material to replace. Used by: replace_material.
  - `targetMaterial` - string - Replacement material. Used by: replace_material.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.colors_get`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `material` - string - Terrain material name (e.g., Grass, Rock, Water, Sand, Slate, Concrete). Used by: fill_*, replace_material, colors_get, colors_set.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.colors_set`

manage material colors.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `material` - string - Terrain material name (e.g., Grass, Rock, Water, Sand, Slate, Concrete). Used by: fill_*, replace_material, colors_get, colors_set.
  - `color` - object - RGB color (0-255). Used by: colors_set.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.read_voxel`

single voxel. read_voxels/write_voxels: bulk voxels. generate: procedural terrain. smooth: smooth terrain.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `position` - object - Position as Vector3. Used by: read_voxel.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.read_voxels`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `region` - object - Rectangular region with min/max corners. Used by: clear_region, replace_material, read_voxels, write_voxels, generate, smooth.
  - `resolution` - number - Voxel resolution (studs per voxel). Used by: read_voxels, write_voxels. Default: 4.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.write_voxels`

bulk voxels.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `region` - object - Rectangular region with min/max corners. Used by: clear_region, replace_material, read_voxels, write_voxels, generate, smooth.
  - `resolution` - number - Voxel resolution (studs per voxel). Used by: read_voxels, write_voxels. Default: 4.
  - `materials` - array<array<array<string>>> - 3D array of material names [x][y][z]. Used by: write_voxels.
  - `occupancy` - array<array<array<number>>> - 3D array of occupancy values [x][y][z] (0-1). Used by: write_voxels.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.generate`

natural procedural terrain: multi-octave fBm, slope-based materials, smooth surface occupancy, optional water and edge blending. Presets: mountains, hills, plains, dunes, islands, canyon.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `region` - object - Rectangular region with min/max corners. Used by: clear_region, replace_material, read_voxels, write_voxels, generate, smooth.
- Optional params:
  - `preset` - "mountains" | "hills" | "plains" | "dunes" | "islands" | "canyon" - Biome preset for natural terrain. Used by: generate. Explicit parameters override preset values.
  - `seed` - number - Random seed for terrain generation. Used by: generate.
  - `baseHeight` - number - Base terrain height in studs. Used by: generate. Default: 32.
  - `amplitude` - number - Height variation amplitude in studs. Used by: generate. Default: 24.
  - `frequency` - number - Noise frequency (0.001-0.1). Used by: generate. Default: 0.01.
  - `octaves` - number - fBm noise octave count (1-8). Used by: generate. Default: 4.
  - `persistence` - number - Amplitude decay between octaves (0-1). Used by: generate. Default: 0.5.
  - `waterLevel` - number - Absolute water surface height in studs. Used by: generate. Empty space below this level is filled with Water.
  - `edgeBlend` - object - Blend generated heights into existing terrain at region borders. Used by: generate.
  - `materialPalette` - object - Material palette override {surface, cliff, shore, underwater}. Used by: generate.
  - `layers` - array<object> - Material layers by height. Used by: generate. Each: {material, maxHeight}.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_terrain.smooth`

smooth terrain.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `region` - object - Rectangular region with min/max corners. Used by: clear_region, replace_material, read_voxels, write_voxels, generate, smooth.
  - `intensity` - number - Smoothing intensity (0-1). Used by: smooth. Default: 0.5.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `spatial_query`

[PRO] Spatial queries: raycast, find ground, check placement, multi-raycast, scan area, find flat areas, find spawn positions, analyze walkable, spatial map, find empty space, get bounds, snap to grid, check collision.

### `spatial_query.raycast`

single ray.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `origin` - object - Ray origin as Vector3. Used by: raycast.
  - `direction` - object - Ray direction and length as Vector3. Used by: raycast.
  - `filterType` - "Exclude" | "Include" - Raycast filter type. Used by: raycast, multi_raycast. Default: "Exclude".
  - `filterList` - array<string> - Instance paths to filter. Used by: raycast, multi_raycast, find_ground, check_placement, scan_area. Alias: filterInstances.
  - `filterInstances` - array<string> - Instance paths to filter (alias for filterList). Used by: raycast, multi_raycast, find_ground, check_placement, scan_area.
  - `ignoreWater` - boolean - Ignore terrain water. Used by: raycast, multi_raycast. Default: false.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.find_ground`

ground below point.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `maxDistance` - number - Maximum distance for ground search. Used by: find_ground. Default: 1000.
  - `position` - object - Position as Vector3. Used by: find_ground (cast from here), check_placement (center), collision (hypothetical position).
  - `filterList` - array<string> - Instance paths to filter. Used by: raycast, multi_raycast, find_ground, check_placement, scan_area. Alias: filterInstances.
  - `filterInstances` - array<string> - Instance paths to filter (alias for filterList). Used by: raycast, multi_raycast, find_ground, check_placement, scan_area.
  - `offset` - number - Vertical offset for ground position. Used by: find_ground. Default: 0.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.check_placement`

collision-free placement check.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `position` - object - Position as Vector3. Used by: find_ground (cast from here), check_placement (center), collision (hypothetical position).
  - `size` - object - Size as Vector3. Used by: check_placement (object size), find_space (required space size), scan_area (area X/Z dimensions).
  - `filterList` - array<string> - Instance paths to filter. Used by: raycast, multi_raycast, find_ground, check_placement, scan_area. Alias: filterInstances.
  - `filterInstances` - array<string> - Instance paths to filter (alias for filterList). Used by: raycast, multi_raycast, find_ground, check_placement, scan_area.
  - `rotation` - object - Rotation in degrees. Used by: check_placement.
  - `checkGround` - boolean - Verify ground support for placement. Used by: check_placement. Default: true.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.multi_raycast`

batch rays.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `filterType` - "Exclude" | "Include" - Raycast filter type. Used by: raycast, multi_raycast. Default: "Exclude".
  - `filterList` - array<string> - Instance paths to filter. Used by: raycast, multi_raycast, find_ground, check_placement, scan_area. Alias: filterInstances.
  - `filterInstances` - array<string> - Instance paths to filter (alias for filterList). Used by: raycast, multi_raycast, find_ground, check_placement, scan_area.
  - `ignoreWater` - boolean - Ignore terrain water. Used by: raycast, multi_raycast. Default: false.
  - `rays` - array<object> - Array of ray specifications. Used by: multi_raycast. Max 50 rays.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.scan_area`

heightmap generation.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `size` - object - Size as Vector3. Used by: check_placement (object size), find_space (required space size), scan_area (area X/Z dimensions).
  - `filterList` - array<string> - Instance paths to filter. Used by: raycast, multi_raycast, find_ground, check_placement, scan_area. Alias: filterInstances.
  - `filterInstances` - array<string> - Instance paths to filter (alias for filterList). Used by: raycast, multi_raycast, find_ground, check_placement, scan_area.
  - `center` - object - Center point for area scan. Used by: scan_area.
  - `resolution` - number - Grid resolution in studs. Used by: scan_area, analyze_walkable. Default: 4.
  - `maxResults` - number - Maximum results. Used by: spatial_map (default: 500), scan_area (default: 500), find_flat (default: 10).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.find_flat`

flat areas for building.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `searchArea` - object - Bounding box for search. Used by: find_flat, find_spawn, find_space.
  - `minSize` - object - Minimum flat area size. Used by: find_flat.
  - `maxSlope` - number - Maximum slope in degrees. Used by: find_flat (default: 10), analyze_walkable (default: 45).
  - `tolerance` - number - Height variation tolerance in studs. Used by: find_flat.
  - `maxResults` - number - Maximum results. Used by: spatial_map (default: 500), scan_area (default: 500), find_flat (default: 10).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.find_spawn`

spawn positions.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `searchArea` - object - Bounding box for search. Used by: find_flat, find_spawn, find_space.
  - `spawnSize` - object - Size of spawning entity. Used by: find_spawn. Default: {x:4, y:5, z:4}.
  - `minSpacing` - number - Minimum distance between spawn positions. Used by: find_spawn. Default: 10.
  - `preferOutdoor` - boolean - Prefer open sky positions. Used by: find_spawn. Default: false.
  - `count` - number - Number of results to find. Used by: find_spawn. Default: 10.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.analyze_walkable`

walkability grid.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `area` - object - Bounding box for analysis. Used by: analyze_walkable. Contains min/max.
  - `maxSlope` - number - Maximum slope in degrees. Used by: find_flat (default: 10), analyze_walkable (default: 45).
  - `resolution` - number - Grid resolution in studs. Used by: scan_area, analyze_walkable. Default: 4.
  - `characterHeight` - number - Character height for clearance checks. Used by: analyze_walkable. Default: 5.
  - `maxStepHeight` - number - Maximum step height. Used by: analyze_walkable. Default: 2.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.spatial_map`

all BasePart positions.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `path` -> `rootPath`
- Required params: none
- Optional params:
  - `path` - string - Instance path. Used by: bounds (optional), snap_grid (required), collision (required), spatial_map (rootPath alias).
  - `rootPath` - string - Root path for spatial map scan. Used by: spatial_map. Default: "game.Workspace".
  - `includeModels` - boolean - Include Model bounding boxes. Used by: spatial_map. Default: true.
  - `maxResults` - number - Maximum results. Used by: spatial_map (default: 500), scan_area (default: 500), find_flat (default: 10).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.find_space`

empty space for object.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `size` - object - Size as Vector3. Used by: check_placement (object size), find_space (required space size), scan_area (area X/Z dimensions).
  - `searchArea` - object - Bounding box for search. Used by: find_flat, find_spawn, find_space.
  - `gridSize` - number - Grid snap size in studs. Used by: snap_grid (default: 4), find_space (default: 4).
  - `gridSnap` - number - Grid snap size. Alias for gridSize.
  - `padding` - number - Minimum distance from other objects. Used by: find_space. Default: 1.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.bounds`

bounding box.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `path` - string - Instance path. Used by: bounds (optional), snap_grid (required), collision (required), spatial_map (rootPath alias).
  - `paths` - array<string> - Multiple instance paths for batch bounds. Used by: bounds.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.snap_grid`

snap position to grid.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: bounds (optional), snap_grid (required), collision (required), spatial_map (rootPath alias).
- Optional params:
  - `gridSize` - number - Grid snap size in studs. Used by: snap_grid (default: 4), find_space (default: 4).
  - `gridSnap` - number - Grid snap size. Alias for gridSize.
  - `axes` - array<"x" | "y" | "z"> - Axes to snap. Used by: snap_grid. Default: ["x","y","z"]. Use ["x","z"] for horizontal only.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `spatial_query.collision`

Estimate world-axis-aligned bounding-box overlap. Evidence source is aabb_broad_phase.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `path` - string - Instance path. Used by: bounds (optional), snap_grid (required), collision (required), spatial_map (rootPath alias).
- Optional params:
  - `position` - object - Position as Vector3. Used by: find_ground (cast from here), check_placement (center), collision (hypothetical position).
  - `ignorePaths` - array<string> - Instance paths to ignore in collision check. Used by: collision.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_assets`

[PRO] Asset management: insert models by ID, get asset info, search creator store, insert free models/packages, export selection JSON, inspect MeshPart references, generate/review Roblox models, round-trip .rbxm files through Asset Library, and generate local thumbnails.

### `manage_assets.insert`

insert model by asset ID.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `assetId` - number - Roblox asset ID. Used by: insert (required), info (required), insert_free (required), insert_package (required).
- Optional params:
  - `parent` - string - Parent path for inserted asset. Used by: insert, search_insert, insert_free, insert_package. Default: "game.Workspace".
  - `name` - string - Optional name for inserted instance.
  - `position` - object - Position to place the model. Used by: insert, insert_free.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.info`

get asset metadata.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `assetId` - number - Roblox asset ID. Used by: insert (required), info (required), insert_free (required), insert_package (required).
- Optional params:
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.search`

Search free models in Studio, or query public Creator Store decals and their backing images through the Bridge. Use the returned imageUri for UI and verify it in Studio. isFree can be null.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `maxResults` -> `limit`
- Required params:
  - `query` - string - Search keyword. Used by: search (required), search_insert (required). E.g., "monster", "tree", "car".
- Optional params:
  - `maxResults` - number - Maximum search results for search. Default: 10. Image/decal searches require a positive integer and return at most 50 results.
  - `category` - string - For search, use model (default), decal (Creator Store listing), or image (the backing image of a matching decal). Also used by export_selection_rbxm, export_path_rbxm, review_model, generate_model, import_rbxm, and generate_thumbnail. upload_asset may omit this and use assetType/selection auto-detection.
  - `sortType` - string - Custom sorting is unsupported for search. Omit sortType to use the source order.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.search_insert`

search and insert first match.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `query` - string - Search keyword. Used by: search (required), search_insert (required). E.g., "monster", "tree", "car".
- Optional params:
  - `parent` - string - Parent path for inserted asset. Used by: insert, search_insert, insert_free, insert_package. Default: "game.Workspace".
  - `name` - string - Optional name for inserted instance.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.insert_free`

insert free model.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `assetId` - number - Roblox asset ID. Used by: insert (required), info (required), insert_free (required), insert_package (required).
- Optional params:
  - `parent` - string - Parent path for inserted asset. Used by: insert, search_insert, insert_free, insert_package. Default: "game.Workspace".
  - `name` - string - Optional name for inserted instance.
  - `position` - object - Position to place the model. Used by: insert, insert_free.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.insert_package`

insert package.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `assetId` - number - Roblox asset ID. Used by: insert (required), info (required), insert_free (required), insert_package (required).
- Optional params:
  - `parent` - string - Parent path for inserted asset. Used by: insert, search_insert, insert_free, insert_package. Default: "game.Workspace".
  - `name` - string - Optional name for inserted instance.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.export_selection_json`

return a JSON snapshot of the current Studio selection.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `format` - string - Export format. Used by: export_selection_json.
  - `includeProperties` - boolean - Include all properties in export. Used by: export_selection_json. Default: false.
  - `includeChildren` - boolean - Include children in export. Used by: export_selection_json. Default: false.
  - `maxDepth` - number - Maximum depth below the root. For inspect_mesh_usage, use an integer from 1 to 64 (default 16). Also used by export_selection_json (default 5), review_model, and generate_model.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.export_selection_rbxm`

serialize the current Studio selection to a local Asset Library .rbxm asset.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `category` - string - For search, use model (default), decal (Creator Store listing), or image (the backing image of a matching decal). Also used by export_selection_rbxm, export_path_rbxm, review_model, generate_model, import_rbxm, and generate_thumbnail. upload_asset may omit this and use assetType/selection auto-detection.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `scope` - "place" | "shared" - Asset Library scope. Used by: export_selection_rbxm, export_path_rbxm, review_model, import_rbxm, generate_thumbnail. Default: place.
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `displayName` - string - Asset Library display name or Studio upload display name. Used by: export_selection_rbxm, export_path_rbxm, review_model, generate_model, upload_asset.
  - `description` - string - Asset Library description or Studio upload description. Used by: export_selection_rbxm, export_path_rbxm, review_model, upload_asset.
  - `thumbnailMode` - "none" | "auto" - Optional preview policy for export_selection_rbxm, export_path_rbxm, and review_model. Omit or use auto to follow the Asset Library setting for assets created with WEPPY. Use none to skip automatic creation for this save.
  - `uploadMode` - "auto" | "model" | "embeddedResources" | "localOnly" - Studio-local upload behavior for .rbxm registration actions. auto uploads the selected object as a Roblox Model asset first, model requires that path, embeddedResources uploads only generated Mesh/Image resources, and localOnly skips Roblox upload. Used by: export_selection_rbxm, export_path_rbxm, review_model. Default: localOnly.
  - `uploadTemporaryAssets` - boolean - Explicit user approval for Studio-local CreateAssetAsync uploads before .rbxm registration. Used by: export_selection_rbxm, export_path_rbxm, review_model. Default: false; set true only after user approval.
  - `creatorType` - "user" | "group" - Optional Roblox creator type for Studio-local temporary asset upload. Used with uploadTemporaryAssets by .rbxm registration actions. Omit to use the logged-in Studio user.
  - `creatorId` - string - Optional Roblox user or group ID for Studio-local temporary asset upload. Used with uploadTemporaryAssets by .rbxm registration actions.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.export_path_rbxm`

serialize one Studio instance path to a local Asset Library .rbxm asset.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `category` - string - For search, use model (default), decal (Creator Store listing), or image (the backing image of a matching decal). Also used by export_selection_rbxm, export_path_rbxm, review_model, generate_model, import_rbxm, and generate_thumbnail. upload_asset may omit this and use assetType/selection auto-detection.
  - `sourcePath` - string - Studio instance path. Used by export_path_rbxm, review_model, inspect_mesh_usage, and upload_asset. For inspect_mesh_usage, provide one unambiguous path such as game.Workspace.Showcase or omit it to use the current selection.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `scope` - "place" | "shared" - Asset Library scope. Used by: export_selection_rbxm, export_path_rbxm, review_model, import_rbxm, generate_thumbnail. Default: place.
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `displayName` - string - Asset Library display name or Studio upload display name. Used by: export_selection_rbxm, export_path_rbxm, review_model, generate_model, upload_asset.
  - `description` - string - Asset Library description or Studio upload description. Used by: export_selection_rbxm, export_path_rbxm, review_model, upload_asset.
  - `thumbnailMode` - "none" | "auto" - Optional preview policy for export_selection_rbxm, export_path_rbxm, and review_model. Omit or use auto to follow the Asset Library setting for assets created with WEPPY. Use none to skip automatic creation for this save.
  - `uploadMode` - "auto" | "model" | "embeddedResources" | "localOnly" - Studio-local upload behavior for .rbxm registration actions. auto uploads the selected object as a Roblox Model asset first, model requires that path, embeddedResources uploads only generated Mesh/Image resources, and localOnly skips Roblox upload. Used by: export_selection_rbxm, export_path_rbxm, review_model. Default: localOnly.
  - `uploadTemporaryAssets` - boolean - Explicit user approval for Studio-local CreateAssetAsync uploads before .rbxm registration. Used by: export_selection_rbxm, export_path_rbxm, review_model. Default: false; set true only after user approval.
  - `creatorType` - "user" | "group" - Optional Roblox creator type for Studio-local temporary asset upload. Used with uploadTemporaryAssets by .rbxm registration actions. Omit to use the logged-in Studio user.
  - `creatorId` - string - Optional Roblox user or group ID for Studio-local temporary asset upload. Used with uploadTemporaryAssets by .rbxm registration actions.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.review_model`

Inspect the model, project named parts in the current Studio view for a focused visual revision, and optionally register it as a local Asset Library .rbxm asset.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `category` - string - For search, use model (default), decal (Creator Store listing), or image (the backing image of a matching decal). Also used by export_selection_rbxm, export_path_rbxm, review_model, generate_model, import_rbxm, and generate_thumbnail. upload_asset may omit this and use assetType/selection auto-detection.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `scope` - "place" | "shared" - Asset Library scope. Used by: export_selection_rbxm, export_path_rbxm, review_model, import_rbxm, generate_thumbnail. Default: place.
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `sourcePath` - string - Studio instance path. Used by export_path_rbxm, review_model, inspect_mesh_usage, and upload_asset. For inspect_mesh_usage, provide one unambiguous path such as game.Workspace.Showcase or omit it to use the current selection.
  - `displayName` - string - Asset Library display name or Studio upload display name. Used by: export_selection_rbxm, export_path_rbxm, review_model, generate_model, upload_asset.
  - `description` - string - Asset Library description or Studio upload description. Used by: export_selection_rbxm, export_path_rbxm, review_model, upload_asset.
  - `thumbnailMode` - "none" | "auto" - Optional preview policy for export_selection_rbxm, export_path_rbxm, and review_model. Omit or use auto to follow the Asset Library setting for assets created with WEPPY. Use none to skip automatic creation for this save.
  - `uploadMode` - "auto" | "model" | "embeddedResources" | "localOnly" - Studio-local upload behavior for .rbxm registration actions. auto uploads the selected object as a Roblox Model asset first, model requires that path, embeddedResources uploads only generated Mesh/Image resources, and localOnly skips Roblox upload. Used by: export_selection_rbxm, export_path_rbxm, review_model. Default: localOnly.
  - `uploadTemporaryAssets` - boolean - Explicit user approval for Studio-local CreateAssetAsync uploads before .rbxm registration. Used by: export_selection_rbxm, export_path_rbxm, review_model. Default: false; set true only after user approval.
  - `creatorType` - "user" | "group" - Optional Roblox creator type for Studio-local temporary asset upload. Used with uploadTemporaryAssets by .rbxm registration actions. Omit to use the logged-in Studio user.
  - `creatorId` - string - Optional Roblox user or group ID for Studio-local temporary asset upload. Used with uploadTemporaryAssets by .rbxm registration actions.
  - `exportToLibrary` - boolean - Whether to register the reviewed model as an Asset Library .rbxm asset. Used by: review_model. Default: false.
  - `expectedUse` - "decorative" | "interactive" | "vehicle" | "character" | "unknown" - Expected model use for QA heuristics. Used by: review_model, generate_model. Default: unknown.
  - `modelExpectations` - object - Optional checks for review_model. An empty object requests observed appearance only. Supply target values from the user, source asset, or measured scene requirements.
  - `visualReview` - object - Plan one revision from the current Studio view. Supply a visible goal, any observation from the actual capture, exact part names in revision priority order to project on screen, and features to preserve. Repeat from the same view after editing.
  - `expectedGroups` - array<string> - Expected child/group names for generated or reviewed model QA. Used by: review_model, generate_model.
  - `maxDescendants` - number - Maximum descendants to inspect, excluding roots. For inspect_mesh_usage, use an integer from 1 to 10000 (default 2000). Also used by review_model and generate_model (default 500).
  - `maxDepth` - number - Maximum depth below the root. For inspect_mesh_usage, use an integer from 1 to 64 (default 16). Also used by export_selection_json (default 5), review_model, and generate_model.
  - `readiness` - "ready" | "review" | "blocked" - Optional readiness gate for Asset Library registration decisions. Used by: review_model, generate_model.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.inspect_mesh_usage`

Inspect a path or the current selection in Studio Edit mode. Report MeshPart references, surface variants, and part flags without changing the scene. Draw calls, FPS and memory are unmeasured.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `sourcePath` - string - Studio instance path. Used by export_path_rbxm, review_model, inspect_mesh_usage, and upload_asset. For inspect_mesh_usage, provide one unambiguous path such as game.Workspace.Showcase or omit it to use the current selection.
  - `maxDescendants` - number - Maximum descendants to inspect, excluding roots. For inspect_mesh_usage, use an integer from 1 to 10000 (default 2000). Also used by review_model and generate_model (default 500).
  - `maxDepth` - number - Maximum depth below the root. For inspect_mesh_usage, use an integer from 1 to 64 (default 16). Also used by export_selection_json (default 5), review_model, and generate_model.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.generate_model`

Generate a Roblox Model in Studio with GenerationService from a prompt and optional reference image. Return the Studio path/review metadata without saving or uploading.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `prompt` - string - Text prompt for Roblox GenerationService model generation. Used by: generate_model.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `category` - string - For search, use model (default), decal (Creator Store listing), or image (the backing image of a matching decal). Also used by export_selection_rbxm, export_path_rbxm, review_model, generate_model, import_rbxm, and generate_thumbnail. upload_asset may omit this and use assetType/selection auto-detection.
  - `referenceImageAssetId` - string - Optional Roblox Image asset ID for generate_model, as a positive decimal string. Use an image accessible to this Studio session. For a Creator Store decal, use its backing image ID (imageAssetId from search). Local files, URLs, and decal listing IDs are unsupported.
  - `schemaMode` - "predefined" | "custom" - Generation schema mode. Used by: generate_model. Default: predefined.
  - `predefinedSchema` - "Body1" | "Car5" - Roblox predefined model schema. Used by: generate_model when schemaMode=predefined. Default: Body1.
  - `schemaGroups` - array<string> - Custom schema group names for generated model segmentation. Used by: generate_model when schemaMode=custom.
  - `size` - object - Requested approximate generated model bounds in studs. Used by: generate_model.
  - `maxTriangles` - number - Maximum triangle budget requested from Roblox GenerationService. Used by: generate_model.
  - `generateTextures` - boolean - Whether Roblox GenerationService should generate textures. Used by: generate_model. Default: true.
  - `review` - boolean - Whether to run post-generation/review QA. Used by: generate_model. Default: true.
  - `targetParent` - string - Studio parent path for imported/generated instances. Used by: import_rbxm, generate_model. Default: game.Workspace.
  - `name` - string - Optional name for inserted instance.
  - `displayName` - string - Asset Library display name or Studio upload display name. Used by: export_selection_rbxm, export_path_rbxm, review_model, generate_model, upload_asset.
  - `expectedUse` - "decorative" | "interactive" | "vehicle" | "character" | "unknown" - Expected model use for QA heuristics. Used by: review_model, generate_model. Default: unknown.
  - `expectedGroups` - array<string> - Expected child/group names for generated or reviewed model QA. Used by: review_model, generate_model.
  - `maxDescendants` - number - Maximum descendants to inspect, excluding roots. For inspect_mesh_usage, use an integer from 1 to 10000 (default 2000). Also used by review_model and generate_model (default 500).
  - `maxDepth` - number - Maximum depth below the root. For inspect_mesh_usage, use an integer from 1 to 64 (default 16). Also used by export_selection_json (default 5), review_model, and generate_model.
  - `readiness` - "ready" | "review" | "blocked" - Optional readiness gate for Asset Library registration decisions. Used by: review_model, generate_model.
  - `anchorMode` - "none" | "all" - How to anchor generated BaseParts before review/export. Used by: generate_model. Default: all.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.upload_asset`

Upload the current selection or sourcePath through Studio-local AssetService with automatic Model/Mesh/Image type selection, without saving a local .rbxm.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `mutating`
- Param aliases: none
- Required params: none
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `category` - string - For search, use model (default), decal (Creator Store listing), or image (the backing image of a matching decal). Also used by export_selection_rbxm, export_path_rbxm, review_model, generate_model, import_rbxm, and generate_thumbnail. upload_asset may omit this and use assetType/selection auto-detection.
  - `assetType` - "auto" | "model" | "mesh" | "image" - Roblox Studio-local upload asset type. Used by: upload_asset. Default: auto, which selects Model/Mesh/Image from the selected Studio object.
  - `sourcePath` - string - Studio instance path. Used by export_path_rbxm, review_model, inspect_mesh_usage, and upload_asset. For inspect_mesh_usage, provide one unambiguous path such as game.Workspace.Showcase or omit it to use the current selection.
  - `displayName` - string - Asset Library display name or Studio upload display name. Used by: export_selection_rbxm, export_path_rbxm, review_model, generate_model, upload_asset.
  - `description` - string - Asset Library description or Studio upload description. Used by: export_selection_rbxm, export_path_rbxm, review_model, upload_asset.
  - `creatorType` - "user" | "group" - Optional Roblox creator type for Studio-local temporary asset upload. Used with uploadTemporaryAssets by .rbxm registration actions. Omit to use the logged-in Studio user.
  - `creatorId` - string - Optional Roblox user or group ID for Studio-local temporary asset upload. Used with uploadTemporaryAssets by .rbxm registration actions.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.import_rbxm`

import an Asset Library .rbxm asset into Studio under a target parent.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `category` - string - For search, use model (default), decal (Creator Store listing), or image (the backing image of a matching decal). Also used by export_selection_rbxm, export_path_rbxm, review_model, generate_model, import_rbxm, and generate_thumbnail. upload_asset may omit this and use assetType/selection auto-detection.
  - `assetLibraryAssetId` - string - Asset Library asset ID. Used by: import_rbxm, generate_thumbnail.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `scope` - "place" | "shared" - Asset Library scope. Used by: export_selection_rbxm, export_path_rbxm, review_model, import_rbxm, generate_thumbnail. Default: place.
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `targetParent` - string - Studio parent path for imported/generated instances. Used by: import_rbxm, generate_model. Default: game.Workspace.
  - `name` - string - Optional name for inserted instance.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_assets.generate_thumbnail`

generate or replace the thumbnail of an Asset Library .rbxm asset and save a moving preview for supported animation clips and effect presets.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `category` - string - For search, use model (default), decal (Creator Store listing), or image (the backing image of a matching decal). Also used by export_selection_rbxm, export_path_rbxm, review_model, generate_model, import_rbxm, and generate_thumbnail. upload_asset may omit this and use assetType/selection auto-detection.
  - `assetLibraryAssetId` - string - Asset Library asset ID. Used by: import_rbxm, generate_thumbnail.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `scope` - "place" | "shared" - Asset Library scope. Used by: export_selection_rbxm, export_path_rbxm, review_model, import_rbxm, generate_thumbnail. Default: place.
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Place ID for place-scoped Asset Library .rbxm round-trip operations. For other manage_assets Studio/plugin actions, this also acts as an optional Studio target selector.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_open_cloud_assets`

[PRO] Roblox Open Cloud asset upload: preflight diagnostics, credential status, category capabilities, Asset Library-backed API key and official Studio MCP uploads, existing asset linking, updates, metadata and version reads, dependency lookups, package notes, operation polling, and resumable upload jobs. Does not expose delete/archive/restore actions.

### `manage_open_cloud_assets.preflight`

check API key credentials, Assets Read/Write permissions, Creator, category, and the local file without uploading. Credential guidance: In Roblox Creator Hub, create an API key, add Assets under Access Permissions, enable both Read and Write, then save and test the key in WEPPY Assets settings. File guidance: Check that the selected asset category, file extension, and file size satisfy the Roblox Assets API requirements.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `filePath` - string - Local file path on the MCP server machine. Used by: upload, link, update.
  - `category` - "image" | "decal" | "audio" | "mesh" | "model" | "video" | "animation" - WEPPY asset category. Used by: upload, link, update. The link action does not support decal because it requires the backing Image asset ID.
  - `creatorType` - "user" | "group" - Asset creator owner type. Used by: upload, update. Defaults to saved credential metadata when available.
  - `creatorId` - string - User ID or group ID for the asset creator. Used by: upload, update. Defaults to saved credential metadata when available.

### `manage_open_cloud_assets.credential_status`

check local Open Cloud credential status without exposing the raw API key.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params: none

### `manage_open_cloud_assets.capabilities`

list supported upload categories, extensions, and update capabilities.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params: none

### `manage_open_cloud_assets.upload`

upload a local file using an API key, or use official Studio MCP to upload assets owned by the selected game owner. For Studio setup, guide the user through the MCP menu at the bottom-right of Roblox Studio, including MCP Servers, MCP Permissions, and the source folder. For Video, explain the fee and confirm approval before submitting.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `filePath` - string - Local file path on the MCP server machine. Used by: upload, link, update.
  - `category` - "image" | "decal" | "audio" | "mesh" | "model" | "video" | "animation" - WEPPY asset category. Used by: upload, link, update. The link action does not support decal because it requires the backing Image asset ID.
  - `displayName` - string - Roblox asset display name. Used by: upload, link, update.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `provider` - "apiKey" | "studio" - Upload method. studio uses the game open in Roblox Studio. If setup is missing, direct the user to the MCP menu at the bottom-right of the editor to enable the connection and approve asset access and the source folder. Mesh uses apiKey.
  - `continueDecal` - boolean - Confirm continuing an existing Studio Decal upload with the same original file after its Decal ID is available. Does not create another Decal.
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.
  - `description` - string - Roblox asset description. Used by: upload, link, update.
  - `creatorType` - "user" | "group" - Asset creator owner type. Used by: upload, update. Defaults to saved credential metadata when available.
  - `creatorId` - string - User ID or group ID for the asset creator. Used by: upload, update. Defaults to saved credential metadata when available.
  - `expectedPrice` - number - Expected upload fee in Robux. For video, show the file, Creator, and 2,000 Robux fee to the user and pass 2000 only after they approve the charge.
  - `waitForOperation` - boolean - When true, poll the returned Open Cloud operation until done or timeout. Used by: upload, update.
  - `operationPollTimeoutMs` - number - Maximum operation polling time in milliseconds. Used by: upload, update when waitForOperation is true.
  - `operationPollIntervalMs` - number - Operation polling interval in milliseconds. Used by: upload, update when waitForOperation is true.

### `manage_open_cloud_assets.link`

link an existing non-Decal Roblox asset ID and local source file to the Asset Library without creating another Roblox asset.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `assetId` - string - Roblox asset ID. Used by: link (required), update (required), info (required), list_versions (required), list_dependencies (required).
  - `filePath` - string - Local file path on the MCP server machine. Used by: upload, link, update.
  - `category` - "image" | "decal" | "audio" | "mesh" | "model" | "video" | "animation" - WEPPY asset category. Used by: upload, link, update. The link action does not support decal because it requires the backing Image asset ID.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.
  - `displayName` - string - Roblox asset display name. Used by: upload, link, update.
  - `description` - string - Roblox asset description. Used by: upload, link, update.

### `manage_open_cloud_assets.update`

update an existing Roblox asset through Open Cloud.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `assetId` - string - Roblox asset ID. Used by: link (required), update (required), info (required), list_versions (required), list_dependencies (required).
  - `category` - "image" | "decal" | "audio" | "mesh" | "model" | "video" | "animation" - WEPPY asset category. Used by: upload, link, update. The link action does not support decal because it requires the backing Image asset ID.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `filePath` - string - Local file path on the MCP server machine. Used by: upload, link, update.
  - `displayName` - string - Roblox asset display name. Used by: upload, link, update.
  - `description` - string - Roblox asset description. Used by: upload, link, update.
  - `creatorType` - "user" | "group" - Asset creator owner type. Used by: upload, update. Defaults to saved credential metadata when available.
  - `creatorId` - string - User ID or group ID for the asset creator. Used by: upload, update. Defaults to saved credential metadata when available.
  - `expectedPrice` - number - Expected upload fee in Robux. For video, show the file, Creator, and 2,000 Robux fee to the user and pass 2000 only after they approve the charge.
  - `updateMask` - array<string> - Metadata fields to update. Used by: update.
  - `waitForOperation` - boolean - When true, poll the returned Open Cloud operation until done or timeout. Used by: upload, update.
  - `operationPollTimeoutMs` - number - Maximum operation polling time in milliseconds. Used by: upload, update when waitForOperation is true.
  - `operationPollIntervalMs` - number - Operation polling interval in milliseconds. Used by: upload, update when waitForOperation is true.

### `manage_open_cloud_assets.info`

read Roblox asset metadata through Open Cloud.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `assetId` - string - Roblox asset ID. Used by: link (required), update (required), info (required), list_versions (required), list_dependencies (required).
- Optional params:
  - `readMask` - array<string> - Asset metadata fields to retrieve. Used by: info.

### `manage_open_cloud_assets.list_versions`

read a page of registered Roblox asset versions using an Open Cloud API key with asset:read. Publishing history for a Place does not establish the version running in production.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `assetId` - string - Roblox asset ID. Used by: link (required), update (required), info (required), list_versions (required), list_dependencies (required).
- Optional params:
  - `profileId` - string - Optional Open Cloud profile for version, dependency or package note reads. Omit to use the environment key or active profile.
  - `pageSize` - number - Integer page limit. list_versions uses 1 through 50 (default 8). list_dependencies uses 1 through 500 (default 50).
  - `pageToken` - string - Opaque nextPageToken from a previous page. Keep the same asset, credentials, and query when continuing.
  - `publishedOnly` - boolean - Use the Roblox published version filter in list_versions. For a Place this reports publishing history.

### `manage_open_cloud_assets.list_dependencies`

read a page of dependencies for one registered Roblox asset version using the experimental Open Cloud API. Use assetId and any assetVersion from system_info.publish_asset_check. Access statuses describe Roblox dependency records. Verify permissions for the target Experience separately.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `assetId` - string - Roblox asset ID. Used by: link (required), update (required), info (required), list_versions (required), list_dependencies (required).
- Optional params:
  - `versionNumber` - string - Positive source version number as a decimal string for list_dependencies. Use sourceVersionNumber from the preceding result when continuing a page.
  - `profileId` - string - Optional Open Cloud profile for version, dependency or package note reads. Omit to use the environment key or active profile.
  - `pageSize` - number - Integer page limit. list_versions uses 1 through 50 (default 8). list_dependencies uses 1 through 500 (default 50).
  - `pageToken` - string - Opaque nextPageToken from a previous page. Keep the same asset, credentials, and query when continuing.

### `manage_open_cloud_assets.list_package_notes`

Read package version notes with asset.package:read. Choose assetId with optional versionNumbers or up to 25 packageVersions. A missing note does not establish that the asset is a package.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `assetId` - string - Roblox asset ID. Used by: link (required), update (required), info (required), list_versions (required), list_dependencies (required).
  - `versionNumbers` - array<string> - Optional distinct version numbers for the one package assetId, as positive decimal strings.
  - `packageVersions` - array<object> - Distinct package asset/version pairs. Omit assetId and versionNumbers when using this list.
  - `profileId` - string - Optional Open Cloud profile for version, dependency or package note reads. Omit to use the environment key or active profile.

### `manage_open_cloud_assets.prepare_upload_job`

Dry-run an upload manifest, persist its local draft and review costs, ownership and issues. No upload or ID map is written. Use an explicit scope and a published placeId for place.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `jobId` - string - Local job ID of up to 64 letters, digits, hyphens or underscores. Start with a letter or digit. Use the original project and scope.
  - `manifest` - object - Upload plan for up to 100 local or Asset Library sources. Use a decimal Creator ID. Set an explicit expectedPrice on every item or in defaults. Keep API keys in Dashboard.
- Optional params:
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.

### `manage_open_cloud_assets.check_upload_job`

Revalidate the saved manifest, sources, credentials, review and prices without submitting. Returns current approval conditions.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `jobId` - string - Local job ID of up to 64 letters, digits, hyphens or underscores. Start with a letter or digit. Use the original project and scope.
- Optional params:
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.

### `manage_open_cloud_assets.list_upload_jobs`

List locally saved upload jobs in a specific scope. Set placeId for place.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
- Optional params:
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.

### `manage_open_cloud_assets.get_upload_job`

Inspect a saved job and per-item status without contacting Roblox.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `jobId` - string - Local job ID of up to 64 letters, digits, hyphens or underscores. Start with a letter or digit. Use the original project and scope.
- Optional params:
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.

### `manage_open_cloud_assets.run_upload_job`

Submit only explicitly approved pending items, or selected retryable failures. Do not use for processing or unknown outcomes. Verify the full cost with the user.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `jobId` - string - Local job ID of up to 64 letters, digits, hyphens or underscores. Start with a letter or digit. Use the original project and scope.
  - `approvalToken` - string - Current token from the checked job. Check again if the project, job or credentials changed. Only use after explicit user confirmation.
  - `confirmUpload` - boolean - True only after the user approves the displayed sources, owner, review and maximum Robux fee for this submission.
  - `expectedTotalPrice` - integer - Maximum total Robux amount for the reviewed manifest, including jobs with a zero fee.
  - `reviewedKeys` - array<string> - Keys the user explicitly reviewed and accepted for this run. Use an empty list if no items require review.
- Optional params:
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.
  - `retryKeys` - array<string> - Retry only these eligible failed items. Omit to submit remaining prepared items.

### `manage_open_cloud_assets.refresh_upload_job`

Check existing operations and reconcile local progress without creating assets.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `jobId` - string - Local job ID of up to 64 letters, digits, hyphens or underscores. Start with a letter or digit. Use the original project and scope.
- Optional params:
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.

### `manage_open_cloud_assets.recover_upload_job`

Verify a user-confirmed existing asset for a submission of unknown outcome. Does not submit a new upload.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `jobId` - string - Local job ID of up to 64 letters, digits, hyphens or underscores. Start with a letter or digit. Use the original project and scope.
  - `key` - string - Item key whose upload outcome needs verification.
  - `robloxAssetId` - string - Positive decimal ID independently confirmed by the user for a previous submission of unknown outcome.
  - `confirmRecovery` - boolean - True after the user verifies the submitted file and existing Roblox ID belong together.
- Optional params:
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.

### `manage_open_cloud_assets.write_upload_job`

After all IDs are verified, atomically save asset-ids.json in the WEPPY job folder. Requires explicit confirmation.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `jobId` - string - Local job ID of up to 64 letters, digits, hyphens or underscores. Start with a letter or digit. Use the original project and scope.
  - `approvalToken` - string - Current token from the checked job. Check again if the project, job or credentials changed. Only use after explicit user confirmation.
  - `confirmWriteback` - boolean - True to atomically store the complete set of IDs in the WEPPY job folder. No game scripts are modified.
- Optional params:
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.

### `manage_open_cloud_assets.operation_status`

read a managed upload by libraryAssetId and category or an API key operation by operationId.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `operationId` - string - Roblox Open Cloud operation ID or operations/{id} path. Used by: operation_status.
  - `libraryAssetId` - string - Asset Library item ID returned by upload. Use with category and scope to resume the same managed upload in operation_status.
  - `category` - "image" | "decal" | "audio" | "mesh" | "model" | "video" | "animation" - WEPPY asset category. Used by: upload, link, update. The link action does not support decal because it requires the backing Image asset ID.
  - `scope` - "place" | "shared" - Asset Library scope. Used by: upload, link. Defaults to place.
  - `projectKey` - string - Registered integrated project key. Must match the active project.
  - `placeKey` - string - Stable Place key for the selected project library. Does not select a Studio window.
  - `targetId` - string - Optional registered target in the selected project. Must agree with the Place selection.
  - `placeId` - number - Asset Library Place ID. Used by upload, link and library operation status for Place scope. Studio uploads in shared scope require an explicit target Place ID.

## Tool: `manage_sync`

Diagnose and recover a Sync session, or compare and sync selected existing scripts once while Sync stays off. Basic: Studio to local. [PRO]: local to Studio, status, history, policy and synced file access.

### `manage_sync.preview_once`

Compare while Sync is off. Supply one Studio selector and instancePaths OR projectKey, revision and targets. No raw source is returned.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `direction` - "forward" | "reverse" - Required for preview_once. forward: Studio to local. [PRO] reverse: local to Studio.
- Optional params:
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. For preview_once all supplied selectors must agree.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. For preview_once all supplied selectors must agree.
  - `placeId` - number - Place ID for sync operations. For preview_once, a Place ID alone must identify exactly one published Studio window.
  - `instancePaths` - array<string> - For a single explicitly selected Studio connection. Use unique existing script paths, e.g. game.ServerScriptService.Main.
  - `projectKey` - string - Registered project for a multi-target preview. Requires revision and targets.
  - `revision` - integer - Project registry revision returned by manage_project.
  - `targets` - array<object> - Registered targets only. Do not combine with a Studio selector, projectTarget or top-level instancePaths.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_sync.sync_once`

Apply selected scripts once. Basic Studio to local, [PRO] local to Studio. The plan fixes direction and targets.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `planId` - string - Unexpired plan for the exact operation issued to this session.
  - `itemIds` - array<string> - Only explicitly selected ready items from the preview.
  - `requestId` - string - Stable request identifier. Keep for the same request.
- Optional params:
  - `sourceIntent` - object - Set mode shared for a shared source in either direction. sync_once reuses the top-level plan and selected items. Script write_file requires mode, planId and itemIds together.
  - `retryOf` - object - Explicit retry after a fresh preview, only for confirmed failed operations of this requester.

### `manage_sync.status_current_place`

get sync status for the current connected place.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. For preview_once all supplied selectors must agree.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. For preview_once all supplied selectors must agree.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_sync.history`

get change history.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. For preview_once all supplied selectors must agree.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. For preview_once all supplied selectors must agree.
  - `placeId` - number - Place ID for sync operations. For preview_once, a Place ID alone must identify exactly one published Studio window.
  - `query` - object - Query parameters for history. Used by: history.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_sync.policy`

get the effective version 2 sync policy and capabilities.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. For preview_once all supplied selectors must agree.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. For preview_once all supplied selectors must agree.
  - `placeId` - number - Place ID for sync operations. For preview_once, a Place ID alone must identify exactly one published Studio window.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_sync.read_file`

read a synced file.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `placeId` - number - Place ID for sync operations. For preview_once, a Place ID alone must identify exactly one published Studio window.
  - `instancePath` - string - Instance path for file read/write. Used by: read_file, write_file.
- Optional params:
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. For preview_once all supplied selectors must agree.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. For preview_once all supplied selectors must agree.
  - `artifact` - "value" - Select the existing ValueBase .value.json instead of the default artifact.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_sync.write_file`

write to a synced file.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `placeId` - number - Place ID for sync operations. For preview_once, a Place ID alone must identify exactly one published Studio window.
  - `instancePath` - string - Instance path for file read/write. Used by: read_file, write_file.
  - `content` - string - File content to write. Used by: write_file.
- Optional params:
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. For preview_once all supplied selectors must agree.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. For preview_once all supplied selectors must agree.
  - `artifact` - "value" - Select the existing ValueBase .value.json instead of the default artifact.
  - `resolutionIntent` - object - For an explicit simple Value edit, bind the requested value in content to the observed Studio value and local version. Requires artifact=value. Check status_current_place for confirmed results.
  - `sourceIntent` - object - Set mode shared for a shared source in either direction. sync_once reuses the top-level plan and selected items. Script write_file requires mode, planId and itemIds together.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_sync.progress`

get real-time sync progress and bandwidth.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. For preview_once all supplied selectors must agree.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. For preview_once all supplied selectors must agree.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_sync.diagnose`

Inspect one connected Studio session and its sync startup failure without writing. Return a scoped recovery plan.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. For preview_once all supplied selectors must agree.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. For preview_once all supplied selectors must agree.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_sync.recover`

Recover only selected items from diagnose. Read request_status before retrying.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `planId` - string - Unexpired plan for the exact operation issued to this session.
  - `itemIds` - array<string> - Only explicitly selected ready items from the preview.
  - `requestId` - string - Stable request identifier. Keep for the same request.
- Optional params: none

## Tool: `workspace_state`

[PRO] Workspace state: full sync, snapshot, recent changes, viewport info, clear history, metadata, scripts, selection info, clear cache, and read-only Edit streaming readiness.

### `workspace_state.sync`

fetch current Workspace state (hierarchy, history, stats).

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `includeMetadata` - boolean - Include metadata (instance counts, timestamps). Used by: sync. Default: true.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `workspace_state.snapshot`

get full instance tree structure.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `workspace_state.changes`

get recent changes (added/removed/modified).

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `limit` - number - Maximum number of changes to return. Used by: changes. Default: 20.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `workspace_state.viewport`

get camera position, FOV, viewport size, selection bounds.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `includeCameraInfo` - boolean - Include camera position and settings. Used by: viewport. Default: true.
  - `includeSelectionBounds` - boolean - Include current selection bounds info. Used by: viewport. Default: true.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `workspace_state.clear_history`

clear change history.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `workspace_state.metadata`

get workspace metadata.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `workspace_state.scripts`

get script list.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `workspace_state.selection_info`

get selection info.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `workspace_state.clear_cache`

clear state cache.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `workspace_state.streaming_readiness`

Inspect Workspace streaming settings and bounded model and script candidates in Edit. Returns source locations and review hints. Use a separate Place copy to test conversion.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `sourcePath` - string - One unambiguous Studio instance path. Restricts the Edit diagnostic to that subtree.
  - `maxDescendants` - integer - Maximum descendants to visit, excluding scan roots. Default 2000.
  - `maxDepth` - integer - Maximum depth below a scan root. Default 16.
  - `maxResults` - integer - Maximum rows returned per evidence category. Default 30.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_logs`

Output logs: get filtered logs, poll incrementally with sinceSeq cursor, clear buffer, get recent errors.

### `manage_logs.get`

retrieve logs with optional level/limit/since/sinceSeq filters.

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases:
  - `level` -> `type`
- Required params: none
- Optional params:
  - `level` - "all" | "error" | "warning" | "info" - Log level filter. Used by: get. Default: "all".
  - `limit` - number - Maximum entries to return. Used by: get (default: 100, max: 500), errors (default: 20, max: 100).
  - `pattern` - string - Text pattern to filter log messages. Used by: get.
  - `since` - number - Unix timestamp in milliseconds. Only logs after this time. Used by: get.
  - `sinceSeq` - number - Return only logs after this sequence number. Cursor mode returns logs oldest-to-newest and includes lastSeq/oldestSeq/hasMore/cursorStatus. Used by: get.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_logs.clear`

clear internal log buffer without resetting seq.

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_logs.errors`

quick access to recent errors only.

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `limit` - number - Maximum entries to return. Used by: get (default: 100, max: 500), errors (default: 20, max: 100).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_settings`

WEPPY settings management. Read and update Dashboard startup, Studio routing, validation, recording, timeout, and logging preferences.

### `manage_settings.get_workspace`

Inspect active storage, the next Sync location, and workspace readiness. Never starts Sync.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params: none

### `manage_settings.preview_workspace_change`

Check a registered project folder, affected connections and outstanding changes. Never creates or moves files.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Registered project with a verified root folder.
- Optional params: none

### `manage_settings.request_workspace_change`

Switch to a previously checked folder. All Sync and Play sessions must be idle.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `planId` - string - Unexpired plan from preview_workspace_change.
  - `requestId` - string - Stable operation ID. Check progress with manage_project.request_status.
- Optional params: none

### `manage_settings.get_runtime_settings`

Read effective and saved preferences, update revisions, and connected Studio choices.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params: none

### `manage_settings.update_runtime_settings`

Update only supplied preferences with revision, or change Studio routing with routingVersion. Never mix both.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params: none
- Optional params:
  - `revision` - string - Current settings revision from get_runtime_settings. Required for saved preferences.
  - `routingVersion` - string - Current Studio routing version from get_runtime_settings. Required for routing changes.
  - `studioRoutingMode` - "recentPriority" | "pinned"
  - `pinnedTargetClientId` - string - Exact connected clientId required in pinned mode.
  - `LOG_LEVEL` - "debug" | "info" | "warn" | "error"
  - `ENABLE_LOCAL_HISTORY` - boolean
  - `ENABLE_LOCAL_STATISTICS` - boolean
  - `ENABLE_CONTEXT_CAPTURE` - boolean
  - `SCRIPT_WRITE_VALIDATION_ENABLED` - boolean
  - `REQUEST_TIMEOUT` - integer - Request timeout in milliseconds.

### `manage_settings.get_dashboard_auto_open`

read the saved Dashboard auto-open preference.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params: none

### `manage_settings.set_dashboard_auto_open`

enable or disable Dashboard auto-open from the next MCP Server start.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `enabled` - boolean - Whether Dashboard should open automatically when WEPPY MCP Server starts. Used by: set_dashboard_auto_open.
- Optional params: none

## Tool: `manage_project`

Optional WEPPY projects. Register Places and Local or Roblox targets with or without environments. Use list or status first. Never infer an environment from the file or publish state. Use request_status with the original requestId. Diagnose storage issues with preview_repair and recover the selected items with repair.

### `manage_project.validate_environment`

Check saved Place inputs, test controls and destination settings before preparing isolated environment copies. Requires Lune to inspect Roblox files. Returns a plan for ready items only.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `fromEnvironmentId` - string - Source environment or explicit null for unassigned local Places.
  - `toEnvironmentId` - string - Registered Staging or Production destination. Preparing a copy never publishes it.
  - `targets` - array<object> - Source and destination target IDs for the same logical Place. Reuse the identical list when preparing.
- Optional params: none

### `manage_project.prepare_environment`

Prepare and recheck selected copies under the project build output. Preserve source Places and never publish. Reuse the same requestId to check an uncertain result.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `fromEnvironmentId` - string - Source environment or explicit null for unassigned local Places.
  - `toEnvironmentId` - string - Registered Staging or Production destination. Preparing a copy never publishes it.
  - `targets` - array<object> - Source and destination target IDs for the same logical Place. Reuse the identical list when preparing.
  - `planId` - string - Server preview for these exact source and destination identities.
  - `itemIds` - array<string> - Selected ready item IDs from the matching plan.
  - `requestId` - string - Stable operation ID for an edit or retry.
- Optional params: none

### `manage_project.list`

List projects, connections and current revision.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `projectKey` - string - Stable key of the registered project.

### `manage_project.get`

Inspect project configuration.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
- Optional params: none

### `manage_project.list_targets`

Find targets matching every supplied filter. Omit environmentId for all or use null for unassigned only.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
- Optional params:
  - `placeKey` - string - Logical Place key shared across environments.
  - `environmentId` - string - Optional environment ID. Set null to clear an assignment or select only unassigned targets.
  - `targetId` - string - Registered target ID.
  - `type` - "local" | "roblox"

### `manage_project.status`

Check matching connections and protection. Omit environmentId for all or use null for unassigned only.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `projectKey` - string - Stable key of the registered project.
  - `placeKey` - string - Logical Place key shared across environments.
  - `environmentId` - string - Optional environment ID. Set null to clear an assignment or select only unassigned targets.
  - `targetId` - string - Registered target ID.
  - `type` - "local" | "roblox"

### `manage_project.activity`

Read operation outcomes, including unconfirmed stages.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `projectKey` - string - Stable key of the registered project.
  - `targetId` - string - Registered target ID.

### `manage_project.resolve_target`

Resolve one verified registered target.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
- Optional params:
  - `placeKey` - string - Logical Place key shared across environments.
  - `environmentId` - string - Optional environment ID. Set null to clear an assignment or select only unassigned targets.
  - `targetId` - string - Registered target ID.
  - `type` - "local" | "roblox"

### `manage_project.validate_target`

Compare registration with current Studio identity.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
- Optional params:
  - `placeKey` - string - Logical Place key shared across environments.
  - `environmentId` - string - Optional environment ID. Set null to clear an assignment or select only unassigned targets.
  - `targetId` - string - Registered target ID.
  - `type` - "local" | "roblox"

### `manage_project.create_project`

Create a project without requiring environments.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `name` - string - Display name of the project, Place or environment.
- Optional params:
  - `projectKey` - string - Stable key of the registered project.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.
  - `storage` - object - Only for an explicitly requested new game project. Use {layout:"integrated",location:"child"|"current",folders?:[...]}. Omit for existing registration. Never recommend a conversion during discovery, everyday use, or folder selection.

### `manage_project.preview_storage`

Compare layout or mirror changes only at the user’s explicit request. Does not create files or activate changes.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `mode` - "integrated" | "mirror" - Explicitly requested conversion of the project or just its verified previous sync mirror.
- Optional params:
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `location` - "child" | "current" - Project folder under the workspace or the current workspace itself.
  - `movePlaceFiles` - boolean - Only with integrated child transfers. Include editing Place files if explicitly selected. Defaults to false. Close those documents and verify their identity first.

### `manage_project.apply_storage`

Request a verified layout transfer after explicit user intent. Check request_status before retrying.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `mode` - "integrated" | "mirror" - Explicitly requested conversion of the project or just its verified previous sync mirror.
  - `planId` - string - Server preview for these exact source and destination identities.
  - `requestId` - string - Stable operation ID for an edit or retry.
- Optional params:
  - `location` - "child" | "current" - Project folder under the workspace or the current workspace itself.
  - `movePlaceFiles` - boolean - Only with integrated child transfers. Include editing Place files if explicitly selected. Defaults to false. Close those documents and verify their identity first.

### `manage_project.update_project`

Rename a project.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `name` - string - Display name of the project, Place or environment.
- Optional params:
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.remove_project`

Remove project registrations.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
- Optional params:
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.create_environment`

Choose an environment name and optionally its purpose.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `name` - string - Display name of the project, Place or environment.
- Optional params:
  - `environmentId` - string - Optional environment ID. Set null to clear an assignment or select only unassigned targets.
  - `purpose` - "development" | "staging" | "production" | "custom" - Explicit environment purpose. Never infer it from a name, ID, or path.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.update_environment`

Edit the environment name. An environment with no purpose may be assigned one explicit purpose.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `environmentId` - string - Optional environment ID. Set null to clear an assignment or select only unassigned targets.
- Optional params:
  - `name` - string - Display name of the project, Place or environment.
  - `purpose` - "development" | "staging" | "production" | "custom" - Explicit environment purpose. Never infer it from a name, ID, or path.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.remove_environment`

Remove an environment.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `environmentId` - string - Optional environment ID. Set null to clear an assignment or select only unassigned targets.
- Optional params:
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.register_place`

Register a logical Place.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `placeKey` - string - Logical Place key shared across environments.
- Optional params:
  - `name` - string - Display name of the project, Place or environment.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.update_place`

Rename a Place without changing its key.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `placeKey` - string - Logical Place key shared across environments.
  - `name` - string - Display name of the project, Place or environment.
- Optional params:
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.remove_place`

Remove a logical Place registration.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `placeKey` - string - Logical Place key shared across environments.
- Optional params:
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.add_target`

Register a target using a connection, file or Roblox identity. Supply projectKey or a new project name.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `placeKey` - string - Logical Place key shared across environments.
  - `type` - "local" | "roblox"
- Optional params:
  - `projectKey` - string - Stable key of the registered project.
  - `environmentId` - string - Optional environment ID. Set null to clear an assignment or select only unassigned targets.
  - `targetId` - string - Registered target ID.
  - `clientId` - string - Exact connected Studio client to register.
  - `generation` - integer - Observed connection generation when selecting a client. Refresh the list after reconnecting.
  - `filePath` - string - Local .rbxl or .rbxlx file for this machine only.
  - `placeId` - integer - Published Roblox Place ID.
  - `universeId` - integer - Published Roblox universe ID.
  - `creatorType` - "User" | "Group"
  - `creatorId` - integer
  - `url` - string - Roblox Place URL.
  - `name` - string - Display name of the project, Place or environment.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.update_target`

Rebind a target or change its optional environment.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `targetId` - string - Registered target ID.
- Optional params:
  - `placeKey` - string - Logical Place key shared across environments.
  - `environmentId` - string - Optional environment ID. Set null to clear an assignment or select only unassigned targets.
  - `type` - "local" | "roblox"
  - `clientId` - string - Exact connected Studio client to register.
  - `generation` - integer - Observed connection generation when selecting a client. Refresh the list after reconnecting.
  - `filePath` - string - Local .rbxl or .rbxlx file for this machine only.
  - `placeId` - integer - Published Roblox Place ID.
  - `universeId` - integer - Published Roblox universe ID.
  - `creatorType` - "User" | "Group"
  - `creatorId` - integer
  - `url` - string - Roblox Place URL.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.remove_target`

Detach one target.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `targetId` - string - Registered target ID.
- Optional params:
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.set_default`

Set a default target.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `targetId` - string - Registered target ID.
- Optional params:
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.share_project`

Explicitly save portable project settings to weppy.project.json.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
- Optional params:
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.configure_sources`

Replace supplied complete sections. Review changed source mappings before activation. Never include personal paths in shared settings.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
- Optional params:
  - `sources` - object - Supply the entire section of version 2 roots, placeSources, scripts and assets. Each script direction defaults to inherit. Use forward for Studio to local or reverse for local to Studio, subject to Sync policy.
  - `development` - object - Development feature descriptors. Registration never executes Luau.
  - `build` - object - Output directory and optional candidate {exclude:[{sourceTargetId,sha256,path,className}],values:[{path,value,environmentId? or targetId?,kind?}]}. Use instance path arrays and non-secret values only.
  - `requestId` - string - Stable operation ID for an edit or retry.

### `manage_project.request_status`

Read progress and item results for a request from this AI session, including one-time Sync without a project. Never starts or retries work.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `requestId` - string - Stable operation ID for an edit or retry.
- Optional params: none

### `manage_project.preview_repair`

Inspect project registration, storage and verified mirror recovery without writing. Return a scoped recovery plan.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
- Optional params:
  - `targetId` - string - Registered target ID.

### `manage_project.repair`

Recover only selected items from preview_repair. Read request_status before retrying.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Stable key of the registered project.
  - `revision` - integer - Latest registry revision returned by list or status. Refresh after edits.
  - `planId` - string - Server preview for these exact source and destination identities.
  - `itemIds` - array<string> - Selected ready item IDs from the matching plan.
  - `requestId` - string - Stable operation ID for an edit or retry.
- Optional params:
  - `targetId` - string - Registered target ID.

## Tool: `manage_sources`

Inspect configured game sources, compare scripts and link shared asset snapshots. Requires a registered project. Use preview before changes.

### `manage_sources.preview`

Compare each registered local source with Studio Edit, or inspect asset and test connections.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `assetKey` - string - Optional configured asset key.
  - `libraryId` - string - Local shared Asset Library item ID.
  - `kind` - "script" | "asset" | "feature" - Return only the selected kind in preview or activity.
  - `libraryScope` - "place" | "shared" - Inspect items stored offline in the selected integrated project library. Select a registered placeKey or targetId for place scope.
  - `placeKey` - string - Stable project Place key for libraryScope place, including unpublished Places.
  - `category` - "image" | "decal" | "audio" | "model" | "mesh" | "animation" | "video" - Optional library category for a scoped preview.

### `manage_sources.activity`

Read recent source activity.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `kind` - "script" | "asset" | "feature" - Return only the selected kind in preview or activity.

### `manage_sources.check_publish`

Scan a registered local Place for test markers and inspect a verified Studio Edit when available. Partial evidence only.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `targetId` - string - Explicit target in this project.
- Optional params: none

### `manage_sources.edit_script`

Edit one registered source after a full script preview. Select placements within one environment. Recover and verify the selected edits, or set localOnly to exclude Studio.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
  - `sourceIntent` - object - Explicit scope of a reviewed registered script edit.
  - `source` - string - Replacement text for one registered local script from the selected preview.
- Optional params:
  - `requestId` - string - Stable request identifier. Keep for the same request.
  - `localOnly` - boolean - Keep this version out of Studio, including active folder sync.

### `manage_sources.apply`

Apply selected script changes via a verified connection.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `requestId` - string - Stable request identifier. Keep for the same request.
  - `retryOf` - object - Explicit retry after a fresh preview, only for confirmed failed operations of this requester.
  - `sourceIntent` - object - Explicit scope of a reviewed registered script edit.

### `manage_sources.adopt`

Review a selected edit for adoption into the source only.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `requestId` - string - Stable request identifier. Keep for the same request.
  - `retryOf` - object - Explicit retry after a fresh preview, only for confirmed failed operations of this requester.
  - `sourceIntent` - object - Explicit scope of a reviewed registered script edit.

### `manage_sources.separate`

Separate one reviewed script from shared placement.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `requestId` - string - Stable request identifier. Keep for the same request.
  - `retryOf` - object - Explicit retry after a fresh preview, only for confirmed failed operations of this requester.
  - `sourceIntent` - object - Explicit scope of a reviewed registered script edit.

### `manage_sources.restore`

Recover a selected version after comparing current state.

- Tier: `pro`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `requestId` - string - Stable request identifier. Keep for the same request.
  - `retryOf` - object - Explicit retry after a fresh preview, only for confirmed failed operations of this requester.
  - `sourceIntent` - object - Explicit scope of a reviewed registered script edit.

### `manage_sources.link_asset`

Link a reviewed original to a shared library snapshot.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `assetKey` - string - Optional configured asset key.
  - `libraryId` - string - Local shared Asset Library item ID.
  - `requestId` - string - Stable request identifier. Keep for the same request.
  - `retryOf` - object - Explicit retry after a fresh preview, only for confirmed failed operations of this requester.

### `manage_sources.refresh_asset`

Preserve the previous version and link a new asset snapshot.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `assetKey` - string - Optional configured asset key.
  - `libraryId` - string - Local shared Asset Library item ID.
  - `requestId` - string - Stable request identifier. Keep for the same request.
  - `retryOf` - object - Explicit retry after a fresh preview, only for confirmed failed operations of this requester.

### `manage_sources.unlink_asset`

Disconnect a local binding without deleting files.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `assetKey` - string - Optional configured asset key.
  - `libraryId` - string - Local shared Asset Library item ID.
  - `requestId` - string - Stable request identifier. Keep for the same request.
  - `retryOf` - object - Explicit retry after a fresh preview, only for confirmed failed operations of this requester.

### `manage_sources.restore_asset`

Restore selected bytes from the connected snapshot.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
- Optional params:
  - `targetId` - string - Explicit target in this project.
  - `assetKey` - string - Optional configured asset key.
  - `libraryId` - string - Local shared Asset Library item ID.
  - `requestId` - string - Stable request identifier. Keep for the same request.
  - `retryOf` - object - Explicit retry after a fresh preview, only for confirmed failed operations of this requester.

### `manage_sources.preview_reconcile`

Inspect saved document identity, pending script history and merge recovery without writing. Return a scoped recovery plan.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `targetId` - string - Explicit target in this project.
- Optional params: none

### `manage_sources.reconcile`

Recover only selected items from preview_reconcile. Read request_status before retrying.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectKey` - string - Project key from manage_project.
  - `revision` - integer - Current project revision.
  - `targetId` - string - Explicit target in this project.
  - `planId` - string - Opaque preview ID for this operation.
  - `itemIds` - array<string> - Only reviewed item IDs.
  - `requestId` - string - Stable request identifier. Keep for the same request.
- Optional params: none

## Tool: `manage_community`

WEPPY community account, posts, game reward codes, comments and requested play participation.

### `manage_community.auth_status`

Check the current WEPPY session without creating a guest. If profile or enrollment is required, the user completes it in Dashboard Settings > Community account; the AI cannot submit consent.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.login_start`

Start sign-in without choosing a provider and open the verified URL once in the default browser. The user chooses Google or Roblox on the existing WEPPY login screen in MCP connection mode. browser_opened only confirms the launch request. Keep checking login_finish until completed or expired; do not ask the user to report completion or paste tokens. Manual URL fallback is returned if launch fails.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params: none
- Optional params:
  - `provider` - "google" | "roblox" - Optional compatibility hint. Omit for login_start so the user chooses Google or Roblox on the WEPPY website.
  - `locale` - string - locale
  - `openBrowser` - boolean - For login_start only: open the verified sign-in URL in the default browser (default true). Set false for manual or headless use.
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.login_finish`

Check the current sign-in attempt. While pending, wait at least two seconds and check again until completion or expiry, then resume the user-authorized task.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params: none
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.login_cancel`

login cancel

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params: none
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.sign_out`

sign out

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params: none
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.list`

list

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
- Optional params:
  - `page` - integer - page
  - `query` - string - query
  - `category` - string - category
  - `state` - string - state
  - `sort` - string - sort
  - `language` - string - language
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.detail`

detail

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `postId` - string - postId
- Optional params:
  - `language` - string - language
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.own_posts`

List owned post summaries. Use get_draft to read full content and current revision before editing.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.get_draft`

get draft

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `postId` - string - postId
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.game_preview`

Verify a candidate public Roblox game URL and retrieve game details and image candidates. Infer the target from conversation or the explicitly selected Studio first (Basic manage_properties.get can read game.PlaceId). Do not require a URL template or Pro-only execution. Never use GameId/Universe ID as Place ID, choose an ambiguous Studio automatically, or assume a positive PlaceId proves public access. If the game or public link cannot be confirmed, ask the user about Roblox publication/public access and the correct URL; ask before any Roblox publication and guide manual publishing when unavailable. Temporary lookup failures do not prove the game is unpublished.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `gameUrl` - string - Public Roblox /games/{PlaceId} URL, inferred from known conversation or read-only Studio context when possible. Ask the user only if the target or public link cannot be confirmed. A positive PlaceId alone does not prove public access.
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.image_import`

image import

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `commandId` - string - commandId
  - `candidateId` - string - candidateId
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.image_upload`

image upload

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `commandId` - string - commandId
  - `filePath` - string - filePath
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.draft_create`

Save a private draft and return its command reference. Use get_draft with target_id to read the current revision before publishing.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `commandId` - string - commandId
  - `title` - string - title
  - `body` - string - body
- Optional params:
  - `gameUrl` - string - Public Roblox /games/{PlaceId} URL, inferred from known conversation or read-only Studio context when possible. Ask the user only if the target or public link cannot be confirmed. A positive PlaceId alone does not prove public access.
  - `imageIds` - array<string> - Image IDs
  - `sourceLanguage` - string - sourceLanguage
  - `category` - string - category
  - `support` - object - Reviewed issue fields matching category: bug uses steps/expected/actual; feature problem/desired; question install_method/blocked_step/attempted. Never guess unknown environment.
  - `attachmentIds` - array<string> - Reviewed issue attachment IDs. Omit to preserve existing links; [] removes links. Feedback posts only.
  - `clearSupport` - boolean - Explicitly remove structured issue metadata. Feedback only; cannot combine with support. Omit to preserve metadata.
  - `translations` - object - Optional author-reviewed translations keyed by locale. Supply sourceLanguage. Each regular post translation has title and body. For rewards, supply title and benefits, with optional conditions and codeLocation. Pass only reviewed languages. For game draft edits, include any saved translations that should be retained if replacing this object.
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.draft_update`

draft update

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `commandId` - string - commandId
  - `postId` - string - postId
  - `revision` - integer - revision
  - `title` - string - title
  - `body` - string - body
- Optional params:
  - `imageIds` - array<string> - Image IDs
  - `sourceLanguage` - string - sourceLanguage
  - `category` - string - category
  - `support` - object - Reviewed issue fields matching category: bug uses steps/expected/actual; feature problem/desired; question install_method/blocked_step/attempted. Never guess unknown environment.
  - `attachmentIds` - array<string> - Reviewed issue attachment IDs. Omit to preserve existing links; [] removes links. Feedback posts only.
  - `clearSupport` - boolean - Explicitly remove structured issue metadata. Feedback only; cannot combine with support. Omit to preserve metadata.
  - `translations` - object - Optional author-reviewed translations keyed by locale. Supply sourceLanguage. Each regular post translation has title and body. For rewards, supply title and benefits, with optional conditions and codeLocation. Pass only reviewed languages. For game draft edits, include any saved translations that should be retained if replacing this object.
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.publish`

Publish the reviewed draft on explicit user request. For games, quote first and confirm a nonzero Spark spend with the user; pass the matching revision, expected cost, and event. Do not approve changed costs automatically. Review the optional translations with the original. For games, save translations in the draft before quoting; for tips and issues, include any translated edits in the final publish request.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `commandId` - string - commandId
  - `postId` - string - postId
  - `revision` - integer - revision
- Optional params:
  - `title` - string - title
  - `body` - string - body
  - `category` - string - category
  - `expectedCost` - integer - expectedCost
  - `expectedEvent` - object - Event ID and revision from the current quote. Omit when the quote has no event; the server receives explicit null.
  - `support` - object - Reviewed issue fields matching category: bug uses steps/expected/actual; feature problem/desired; question install_method/blocked_step/attempted. Never guess unknown environment.
  - `attachmentIds` - array<string> - Reviewed issue attachment IDs. Omit to preserve existing links; [] removes links. Feedback posts only.
  - `clearSupport` - boolean - Explicitly remove structured issue metadata. Feedback only; cannot combine with support. Omit to preserve metadata.
  - `sourceLanguage` - string - sourceLanguage
  - `translations` - object - Optional author-reviewed translations keyed by locale. Supply sourceLanguage. Each regular post translation has title and body. For rewards, supply title and benefits, with optional conditions and codeLocation. Pass only reviewed languages. For game draft edits, include any saved translations that should be retained if replacing this object.
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.quote`

quote

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `postId` - string - postId
  - `quoteAction` - "publish" | "promote" - quoteAction
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.promote`

Bump a game post using the current quote and revision after confirming any Spark spend with the user. The server enforces the cooldown and current eligibility.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `commandId` - string - commandId
  - `postId` - string - postId
  - `revision` - integer - revision
  - `expectedCost` - integer - expectedCost
- Optional params:
  - `expectedEvent` - object - Event ID and revision from the current quote. Omit when the quote has no event; the server receives explicit null.
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.delete`

delete

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `commandId` - string - commandId
  - `postId` - string - postId
  - `revision` - integer - revision
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.comments`

comments

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `postId` - string - postId
- Optional params:
  - `cursor` - integer - cursor
  - `limit` - integer - limit
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.comment_create`

Post the user-reviewed comment or reply using their actual experience and current comment permission. Do not invent gameplay experience. The server determines any reward.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `commandId` - string - commandId
  - `postId` - string - postId
  - `body` - string - body
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.comment_reply`

Post the user-reviewed comment or reply using their actual experience and current comment permission. Do not invent gameplay experience. The server determines any reward.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `commandId` - string - commandId
  - `postId` - string - postId
  - `body` - string - body
  - `parentId` - string - parentId
- Optional params:
  - `replyToId` - string - replyToId
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.comment_edit`

comment edit

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `commandId` - string - commandId
  - `commentId` - string - commentId
  - `revision` - integer - revision
  - `body` - string - body
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.comment_delete`

comment delete

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `commandId` - string - commandId
  - `commentId` - string - commentId
  - `revision` - integer - revision
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.play`

Start explicitly requested Play participation and return the validated game URL with separate visit, metrics, and reward-pending results. The user plays the game; this action does not verify game execution or completion.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `postId` - string - postId
  - `commandId` - string - commandId
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.reward_eligibility`

reward eligibility

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `postId` - string - postId
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.activity`

activity

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `activityKind` - "me" | "ledger" - activityKind
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.receipt`

receipt

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `commandId` - string - commandId
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.support_context`

Read observed local environment and AI/Studio candidates without remote login or creating diagnostics. Never pick an affected client from multiple candidates without confirmation.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.attachment_upload`

Upload user-reviewed issue PNG/JPG (4MiB) or ZIP (10MiB). Private until linked to a visible published post.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `commandId` - string - commandId
  - `filePath` - string - filePath
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.attachment_list`

Read permitted attachment metadata for a feedback post.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `board` - "game" | "tips" | "feedback" | "notices" | "benefit" - board
  - `postId` - string - postId
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.attachment_delete`

Delete owned unlinked attachment. Remove linked files with post revision and attachmentIds.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `attachmentId` - string - Issue attachment ID returned by attachment_upload.
  - `commandId` - string - commandId
- Optional params:
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.diagnostics_prepare`

Prepare a local diagnostics ZIP only when needed to investigate a product issue. No remote sign-in, upload or publication. Review logs/project context before sharing. Upload permission alone does not authorize publication. Locale is optional. Collection paths are fixed.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params: none
- Optional params:
  - `locale` - string - locale
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.reward_guide`

Guide Share Link creation without signing in or changing the game. Omit issuanceMethod to ask Creator Dashboard or developer menu regardless of whether a menu exists. Optional developer testing is not a publication condition.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `issuanceMethod` - "creator_dashboard" | "developer_menu" - Choose this only after asking the developer. Omit to show both methods, even if a developer menu already exists.
  - `locale` - string - locale
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.reward_preview`

Preview an unpublished reward post with its current server Spark cost, deletion notice, and selected translations. Show these to the developer and keep the command ID for publication. This action does not publish.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `gameUrl` - string - Public Roblox /games/{PlaceId} URL, inferred from known conversation or read-only Studio context when possible. Ask the user only if the target or public link cannot be confirmed. A positive PlaceId alone does not prove public access.
  - `commandId` - string - commandId
  - `title` - string - title
  - `rewardMethod` - "link" | "code" - Reward redemption method. Use link for an official Roblox Share Link or code as a fallback.
  - `rewardValue` - string - The Roblox Share Link or exact in-game code supplied by the developer. Never invent a value.
  - `benefits` - array<string> - Reward items, in display order. Each item may include a quantity.
- Conditional required params:
  - When `rewardMethod` is `"code"`:
    - `codeLocation` - string - Actual in-game location where the player enters the code. Required for rewardMethod=code.
- Optional params:
  - `conditions` - string - Optional redemption requirements, such as once per account.
  - `codeLocation` - string - Actual in-game location where the player enters the code. Required for rewardMethod=code.
  - `endDate` - string - Optional end date as YYYY-MM-DD in Korea Standard Time.
  - `sourceLanguage` - string - sourceLanguage
  - `translations` - object - Optional author-reviewed translations keyed by locale. Supply sourceLanguage. Each regular post translation has title and body. For rewards, supply title and benefits, with optional conditions and codeLocation. Pass only reviewed languages. For game draft edits, include any saved translations that should be retained if replacing this object.
  - `locale` - string - locale
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

### `manage_community.reward_publish`

Publish the identical reviewed reward on explicit user request, with the same command ID, rewardPreviewId and expectedCost. If the approved cost or any contents change, preview again and ask the user to confirm. Reuse commandId if a result is uncertain.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `gameUrl` - string - Public Roblox /games/{PlaceId} URL, inferred from known conversation or read-only Studio context when possible. Ask the user only if the target or public link cannot be confirmed. A positive PlaceId alone does not prove public access.
  - `commandId` - string - commandId
  - `title` - string - title
  - `rewardMethod` - "link" | "code" - Reward redemption method. Use link for an official Roblox Share Link or code as a fallback.
  - `rewardValue` - string - The Roblox Share Link or exact in-game code supplied by the developer. Never invent a value.
  - `benefits` - array<string> - Reward items, in display order. Each item may include a quantity.
  - `rewardPreviewId` - string - The review ID returned by reward_preview for the identical post, command ID, account and confirmed Spark cost.
  - `expectedCost` - integer - expectedCost
- Conditional required params:
  - When `rewardMethod` is `"code"`:
    - `codeLocation` - string - Actual in-game location where the player enters the code. Required for rewardMethod=code.
- Optional params:
  - `conditions` - string - Optional redemption requirements, such as once per account.
  - `codeLocation` - string - Actual in-game location where the player enters the code. Required for rewardMethod=code.
  - `endDate` - string - Optional end date as YYYY-MM-DD in Korea Standard Time.
  - `sourceLanguage` - string - sourceLanguage
  - `translations` - object - Optional author-reviewed translations keyed by locale. Supply sourceLanguage. Each regular post translation has title and body. For rewards, supply title and benefits, with optional conditions and codeLocation. Pass only reviewed languages. For game draft edits, include any saved translations that should be retained if replacing this object.
  - `locale` - string - locale
  - `flowId` - string - Optional UUID v4 from the Dashboard AI prompt. Reuse only across manage_community calls for that one submission. Do not invent one or include it in content. Grants no permissions.

## Tool: `manage_documents`

Read and save project-local Markdown documents, save optional HTML views, and link them in the WEPPY Dashboard. Works without Roblox Studio.

### `manage_documents.list_documents`

list project Markdown and HTML paths and return the current Dashboard link revision. HTML contents are never returned.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `projectRoot` - string - Exact current project root returned by list_documents. Required as a project guard for writes and optional for reads.
  - `htmlPath` - string - Project-relative HTML path. With list_documents, also returns the SHA-256 of this view. Omit for a Markdown-only link.

### `manage_documents.read_document`

read Markdown in full, list its headings, or read one section. Uses the currently linked Markdown if no path is supplied. Returns the source SHA-256 without changing the Dashboard link.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Conditional required params:
  - When `mode` is `"section"`:
    - `heading` - string - Outline heading ID or exact unique heading title. Required when mode is section.
- Optional params:
  - `projectRoot` - string - Exact current project root returned by list_documents. Required as a project guard for writes and optional for reads.
  - `path` - string - Project-relative Markdown path. Required by save_document. Omit in read_document to use the currently linked Markdown.
  - `mode` - "full" | "outline" | "section" - Which part of the Markdown to read. Defaults to full.
  - `heading` - string - Outline heading ID or exact unique heading title. Required when mode is section.

### `manage_documents.save_document`

save Markdown against the expected file version and record the change in project document history.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectRoot` - string - Exact current project root returned by list_documents. Required as a project guard for writes and optional for reads.
  - `path` - string - Project-relative Markdown path. Required by save_document. Omit in read_document to use the currently linked Markdown.
  - `markdown` - string - Complete Markdown source to save.
  - `expectedSha256` - string - Current file SHA-256, or "new" when creating a file. The save fails if the file has changed.
- Optional params:
  - `requestId` - string - Optional save_document retry identifier. Reuse only for a retry of the same save with identical inputs.
  - `relatedGameChange` - object - Link an explicitly identified related game session only. Do not infer a session from time or the active Place.

### `manage_documents.save_view`

save an HTML view against its expected file version and verify that its Markdown basis is current before writing.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectRoot` - string - Exact current project root returned by list_documents. Required as a project guard for writes and optional for reads.
  - `sourcePath` - string - Project-relative path to the Markdown source for the view.
  - `sourceSha256` - string - SHA-256 of the Markdown bytes used to author the HTML view, returned by read_document.
  - `htmlPath` - string - Project-relative HTML path. With list_documents, also returns the SHA-256 of this view. Omit for a Markdown-only link.
  - `html` - string - Complete HTML view to save. The server records the source SHA-256 in the view.
  - `expectedSha256` - string - Current file SHA-256, or "new" when creating a file. The save fails if the file has changed.
- Optional params: none

### `manage_documents.link_view`

change the Dashboard document link against its expected revision. Supply an HTML view path to link it with the Markdown source.

- Tier: `basic`
- Route: `internal`
- Execution mode: `mutating`
- Param aliases: none
- Required params:
  - `projectRoot` - string - Exact current project root returned by list_documents. Required as a project guard for writes and optional for reads.
  - `sourcePath` - string - Project-relative path to the Markdown source for the view.
  - `revision` - string - Current Dashboard document link revision returned by list_documents.
- Optional params:
  - `htmlPath` - string - Project-relative HTML path. With list_documents, also returns the SHA-256 of this view. Omit for a Markdown-only link.

## Tool: `system_info`

System info: ping, connection status, usage tier, and read-only Studio preflight diagnostics. [PRO] place info and services list.

### `system_info.ping`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `message` - string - Optional message to echo back. Used by: ping.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `system_info.connection`

- Tier: `basic`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params: none

### `system_info.usage`

- Tier: `basic`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `system_info.place_info`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `system_info.services`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `system_info.preflight`

diagnose Studio connection, identity, state, publish status, and security capabilities without changing Studio or DataStore state. API Services guidance: In Studio, open File → Experience Settings → Security and enable "Enable Studio Access to API Services". Mesh/Image guidance: In Studio, open File → Experience Settings → Security and enable "Allow Mesh / Image APIs".

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `system_info.publish_asset_check`

Scan the selected Edit Place before Roblox publishing. Reports local or temporary references, registered IDs needing experience permission and moderation checks, and script hints for runtime content. Read-only and bounded. Does not verify published clients. Upload only with authorization, then replace references and verify the published experience in Roblox.

- Tier: `basic`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_studio`

Prepare Playtest values on Basic, and control Roblox Studio playtest lifecycle, automated test runs, runtime values, and editor view/rendering QA workflows on Pro.

### `manage_studio.toggle_ui_preview`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `enabled` - boolean - Boolean value to set. Omit to toggle the current value. Used by: toggle_ui_preview (optional).
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.device_list`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.device_get`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.device_set`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `deviceId` - string - Device preset ID from device_list. Omit to update the active device. Use device_reset to stop simulation.
  - `orientation` - "Portrait" | "LandscapeLeft" | "LandscapeRight" - Phone or Tablet screen orientation. Used by: device_set.
  - `width` - integer - Landscape-basis resolution width, paired with height. Used by: device_set.
  - `height` - integer - Landscape-basis resolution height, paired with width. Used by: device_set.
  - `scalingMode` - "ActualResolution" | "FitToWindow" | "ScaleToPhysicalSize" - Device Simulator display scaling. Used by: device_set.
  - `pixelDensity` - number - Positive pixel density of the active simulated device. Used by: device_set.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.device_reset`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.test_profile_get`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.test_profile_set`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `testProfile` - StudioTestProfile - Optional Player Emulator test profile patch. Used by: test_profile_set, play_start, test_session_start, run_test.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.test_profile_reset`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.experience_language_get`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.experience_language_set`

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `locale` - string - Normalized locale identifier requested for the active Experience Language. Used by: experience_language_set.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.play_start`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `mode` - "play" | "run" - Playtest mode. "play" = Play mode (F5, default), "run" = Run mode (F8). Used by: play_start, run_test.
  - `testProfile` - StudioTestProfile - Optional Player Emulator test profile patch. Used by: test_profile_set, play_start, test_session_start, run_test.
  - `restoreAfterTest` - boolean - Restore the profile snapshot after the play session or automated test finishes. Defaults to true when testProfile is provided. Used by: play_start, test_session_start, run_test.
  - `controlProfileId` - string - Place-scoped Playtest Control Profile ID. Used by: play_start, test_session_start, playtest_prepare, playtest_profile_save, playtest_control_get.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.play_stop`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.play_pause`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.play_resume`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.play_status`

- Tier: `pro`
- Route: `plugin`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.test_session_start`

Start a structured Play-default test session. For call_test_adapter, use target.role and optional args.adapterSource outside args.arguments. Client calls require Play and client-1. Run supports server methods that do not require a player. Optional Play screenshots and video are saved with the Dashboard result using the best available supported capture path.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `scenario` - TestSessionScenario - Structured protocol v1 scenario. Defaults to one Play client. Set visualCapture.screenshot or visualCapture.video only when requested or needed for visual evidence. Used by: test_session_start.
- Optional params:
  - `idempotencyKey` - string - Optional idempotency key scoped to the pinned Studio target and normalized scenario. Used by: test_session_start.
  - `testProfile` - StudioTestProfile - Optional Player Emulator test profile patch. Used by: test_profile_set, play_start, test_session_start, run_test.
  - `restoreAfterTest` - boolean - Restore the profile snapshot after the play session or automated test finishes. Defaults to true when testProfile is provided. Used by: play_start, test_session_start, run_test.
  - `controlProfileId` - string - Place-scoped Playtest Control Profile ID. Used by: play_start, test_session_start, playtest_prepare, playtest_profile_save, playtest_control_get.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_control_get`

Read a Place-scoped Playtest Control Profile or active runtime lease status.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `controlProfileId` - string - Place-scoped Playtest Control Profile ID. Used by: play_start, test_session_start, playtest_prepare, playtest_profile_save, playtest_control_get.
  - `leaseId` - string - Active runtime control lease ID. Used by: playtest_control_get, playtest_control_apply, playtest_control_reset.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_prepare`

Read Place-scoped Playtest readiness, local profiles, and the last verified adapter catalog without opening a lease or applying values.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `controlProfileId` - string - Place-scoped Playtest Control Profile ID. Used by: play_start, test_session_start, playtest_prepare, playtest_profile_save, playtest_control_get.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_binding_candidates`

Read actual supported fields from the current Edit selection or a bounded Play runtime path without creating test code.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `candidateSource` - "selection" | "runtime" - Read candidates from the current Edit selection or a bounded Play runtime path. Used by: playtest_binding_candidates.
- Optional params:
  - `candidateTarget` - TestSessionTarget - Server or client runtime role for a Play-only candidate query. Used by: playtest_binding_candidates.
  - `candidatePath` - StructuredPath - Bounded Play runtime path to inspect. Used by: playtest_binding_candidates.
  - `maxResults` - integer - Maximum candidate fields to return. Used by: playtest_binding_candidates.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_profile_save`

Create, update, delete, or explicitly copy a Place-scoped local Playtest value profile without changing the Roblox DataModel.

- Tier: `basic`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `profileOperation` - "create" | "update" | "delete" | "copy" - Local profile operation. create/update use controlProfile, delete uses controlProfileId, and copy uses source/destination fields. Used by: playtest_profile_save.
- Conditional required params:
  - When `profileOperation` is `"create"`:
    - `controlProfile` - PlaytestControlProfileDraft - Validated local Playtest value profile draft. New v3 controls use applyOnStart=false without a placeholder value until the user explicitly saves one. Used by: playtest_profile_save.
  - When `profileOperation` is `"update"`:
    - `controlProfile` - PlaytestControlProfileDraft - Validated local Playtest value profile draft. New v3 controls use applyOnStart=false without a placeholder value until the user explicitly saves one. Used by: playtest_profile_save.
    - `expectedRevision` - integer - Optimistic revision. For playtest_profile_save update/delete, pass the current stored profile revision. For playtest_control_apply, pass the active runtime lease revision.
  - When `profileOperation` is `"delete"`:
    - `controlProfileId` - string - Place-scoped Playtest Control Profile ID. Used by: play_start, test_session_start, playtest_prepare, playtest_profile_save, playtest_control_get.
    - `expectedRevision` - integer - Optimistic revision. For playtest_profile_save update/delete, pass the current stored profile revision. For playtest_control_apply, pass the active runtime lease revision.
  - When `profileOperation` is `"copy"`:
    - `sourceProfileId` - string - Source profile ID for an explicit copy. Used by: playtest_profile_save.
    - `sourceRevision` - integer - Expected source profile revision for an explicit copy. Used by: playtest_profile_save.
    - `destinationProfileId` - string - New destination profile ID for an explicit copy. Used by: playtest_profile_save.
    - `destinationProfileName` - string - New destination profile name for an explicit copy. Used by: playtest_profile_save.
- Optional params:
  - `controlProfileId` - string - Place-scoped Playtest Control Profile ID. Used by: play_start, test_session_start, playtest_prepare, playtest_profile_save, playtest_control_get.
  - `controlProfile` - PlaytestControlProfileDraft - Validated local Playtest value profile draft. New v3 controls use applyOnStart=false without a placeholder value until the user explicitly saves one. Used by: playtest_profile_save.
  - `expectedRevision` - integer - Optimistic revision. For playtest_profile_save update/delete, pass the current stored profile revision. For playtest_control_apply, pass the active runtime lease revision.
  - `sourceProfileId` - string - Source profile ID for an explicit copy. Used by: playtest_profile_save.
  - `sourceRevision` - integer - Expected source profile revision for an explicit copy. Used by: playtest_profile_save.
  - `sourcePlaceId` - number - Published source Place ID for an explicit profile copy. Used by: playtest_profile_save.
  - `sourcePlaceName` - string - Unpublished source Place name in the current project for an explicit profile copy. Used by: playtest_profile_save.
  - `destinationProfileId` - string - New destination profile ID for an explicit copy. Used by: playtest_profile_save.
  - `destinationProfileName` - string - New destination profile name for an explicit copy. Used by: playtest_profile_save.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_adapter_plan`

Preview a Studio-only registration with role, source, hash, diff and usages. New registrations default to external. Explicitly select a development Studio target, adapterRole and adapterSource=luau to generate a watch or control ModuleScript. Exclude development modules from game releases. remove_legacy only removes a reviewed server module.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `adapterOperation` - "create" | "update" | "remove_entry" | "remove_adapter" | "remove_legacy" - Reviewed managed adapter operation. Used by: playtest_adapter_plan.
  - `adapterId` - string - Test Adapter ID for registration, or verified manifest name for source lookup. Used by: playtest_adapter_plan, playtest_source_open.
- Optional params:
  - `adapterRegistrationId` - string - Stable Dashboard entry ID. Used by create, update, remove_entry adapter plans and playtest_source_open.
  - `adapterRegistrationLabel` - string - User-facing adapter value label. Used by create and update adapter plans.
  - `adapterRegistrationGroup` - string - Dashboard group for the adapter value. Used by create and update adapter plans.
  - `adapterRegistrationKind` - "watch" | "control" | "action" - Reviewed local watch, reversible control, or explicit Action. Used by create and update adapter plans.
  - `adapterRole` - "server" | "client" - Test Agent role. Existing requests default to server. Select explicitly when creating a development Luau module.
  - `adapterSource` - "luau" | "external" - Use luau for a project ModuleScript or external for a local definition. Creation defaults to external. For lookup, update or removal, choose when ambiguous. Used by: playtest_adapter_plan, playtest_source_open.
  - `adapterActionKind` - "enter_owned_region" | "show_local_ui" - Fixed executor for external action registrations. Enter the current Studio test player’s owned region on the server or show an existing PlayerGui element on the client.
  - `adapterActionPath` - StructuredPath - Existing PlayerGui path for show_local_ui only.
  - `adapterLegacyReviewed` - boolean - Only for remove_legacy after separately reviewing ownership and all legacy dependencies. Does not bypass any ownership or hash check.
  - `adapterValueType` - "string" | "number" | "boolean" | "enum" - JSON-compatible adapter value type. Used by create and update adapter plans.
  - `adapterModulePath` - StructuredPath - Existing role-visible game ModuleScript that owns the internal value. Used by create and update adapter plans.
  - `adapterReadMethod` - string - Existing module getter name. Used by create and update adapter plans.
  - `adapterWriteMethod` - string - Existing module setter name for a reversible control. Used by create and update adapter plans.
  - `adapterMethodStyle` - "dot" | "colon" - Explicit dot or colon calling convention for the existing module API. Used by create and update adapter plans.
  - `adapterStudioOnly` - boolean - Studio-only enforcement is mandatory. False requests are rejected.
  - `adapterConstraints` - object - Optional numeric editor constraints. Used by create and update adapter plans.
  - `adapterEnumValues` - array<unknown> - Allowed enum values. Used by create and update adapter plans.
  - `productionExclusionStrategy` - "rojo" | "private_test_place" - Optional publishing note for excluding development Luau from the game release. External definitions stay outside game files. Used by: playtest_adapter_plan.
  - `productionExclusionReference` - string - Optional production project file or configured test Place reference for the exclusion strategy. Used by: playtest_adapter_plan.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_adapter_apply`

Apply one unexpired reviewed managed Test Adapter plan only when the target, definition hash, ownership, usages, and Studio state still match.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `planToken` - string - Unexpired reviewed adapter plan token. Used by: playtest_adapter_apply.
  - `expectedSourceHash` - string - Reviewed current source SHA-256 or absent sentinel. Used by: playtest_adapter_apply.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_source_open`

Open a verified server or client project ModuleScript in Edit without executing it. External definitions have no Studio file. Ambiguous or stale locators require source verification.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `adapterId` - string - Test Adapter ID for registration, or verified manifest name for source lookup. Used by: playtest_adapter_plan, playtest_source_open.
  - `adapterRegistrationId` - string - Stable Dashboard entry ID. Used by create, update, remove_entry adapter plans and playtest_source_open.
- Optional params:
  - `adapterRole` - "server" | "client" - Test Agent role. Existing requests default to server. Select explicitly when creating a development Luau module.
  - `adapterSource` - "luau" | "external" - Use luau for a project ModuleScript or external for a local definition. Creation defaults to external. For lookup, update or removal, choose when ambiguous. Used by: playtest_adapter_plan, playtest_source_open.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_control_apply`

Apply typed Playtest Control values to an active target-pinned lease.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `leaseId` - string - Active runtime control lease ID. Used by: playtest_control_get, playtest_control_apply, playtest_control_reset.
  - `expectedRevision` - integer - Optimistic revision. For playtest_profile_save update/delete, pass the current stored profile revision. For playtest_control_apply, pass the active runtime lease revision.
  - `controlValues` - object - Binding ID to JSON-compatible requested value. Used by: playtest_control_apply.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_control_reset`

Restore all values owned by an active Playtest Control lease.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `leaseId` - string - Active runtime control lease ID. Used by: playtest_control_get, playtest_control_apply, playtest_control_reset.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.playtest_action_execute`

Execute one validated Action from an active Playtest profile without adding it to Reset all restoration.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `leaseId` - string - Active runtime control lease ID. Used by: playtest_control_get, playtest_control_apply, playtest_control_reset.
  - `controlProfileId` - string - Place-scoped Playtest Control Profile ID. Used by: play_start, test_session_start, playtest_prepare, playtest_profile_save, playtest_control_get.
  - `actionId` - string - Stable Action ID from the active Playtest profile. Used by: playtest_action_execute.
  - `actionArguments` - object - Complete JSON-compatible arguments for this execution, including values from fixed Profile inputs. The Test Agent validates the actual method schema without injecting Profile defaults or comparing fixed values. Used by: playtest_action_execute.
  - `expectedProfileRevision` - integer - Expected stored profile revision. Used by: playtest_action_execute.
  - `expectedRevision` - integer - Optimistic revision. For playtest_profile_save update/delete, pass the current stored profile revision. For playtest_control_apply, pass the active runtime lease revision.
  - `requestId` - string - Semantic idempotency identity for one Action click. Reusing it with the same input returns the same result; different input is rejected. Used by: playtest_action_execute.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.test_session_frame`

Capture the current Play viewport as MCP image content during an await_input step.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `sessionId` - string - Structured test session identifier returned by test_session_start. Used by: test_session_status, test_session_stop.
  - `stepId` - string - ID of the active client await_input step.
- Optional params: none

### `manage_studio.test_session_query`

Read instances or properties from the pinned Play client during an active await_input step. The result does not change step or session verdicts.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `sessionId` - string - Structured test session identifier returned by test_session_start. Used by: test_session_status, test_session_stop.
  - `stepId` - string - ID of the active client await_input step.
  - `query` - TestSessionInteractiveQuery - Read-only Play query for the client pinned to the active await_input step. query_instance reads properties and attributes. query_descendants finds exact name and className matches with bounded maxDepth and maxResults.
- Optional params: none

### `manage_studio.test_session_input`

Send one mouse, keyboard or text input to the active await_input step. Retry using the same requestId.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `sessionId` - string - Structured test session identifier returned by test_session_start. Used by: test_session_status, test_session_stop.
  - `stepId` - string - ID of the active client await_input step.
  - `requestId` - string - Semantic idempotency identity for one Action click. Reusing it with the same input returns the same result; different input is rejected. Used by: playtest_action_execute.
  - `inputKind` - "click" | "mouseDown" | "mouseUp" | "keyTap" | "keyDown" | "keyUp" | "text" - Virtual input sent to the active Play client.
- Optional params:
  - `frameId` - string - Latest frame returned by test_session_frame, required for mouse input.
  - `x` - number - Horizontal pixel in the referenced image, measured from its left edge.
  - `y` - number - Vertical pixel in the referenced image, measured from its top edge.
  - `keyCode` - string - Roblox KeyCode name, for example W or Space.
  - `inputText` - string - Text for the focused game TextBox.

### `manage_studio.test_session_continue`

Release held input and finish this await_input step so the scenario can continue.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `sessionId` - string - Structured test session identifier returned by test_session_start. Used by: test_session_status, test_session_stop.
  - `stepId` - string - ID of the active client await_input step.
- Optional params: none

### `manage_studio.test_session_status`

Read a bounded page of structured test session status and step evidence.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `sessionId` - string - Structured test session identifier returned by test_session_start. Used by: test_session_status, test_session_stop.
- Optional params:
  - `stepCursor` - string - Optional opaque cursor returned by a previous status page. Used by: test_session_status.
  - `stepLimit` - integer - Maximum step evidence entries in one status page. Defaults to 20 and cannot exceed 50. Used by: test_session_status.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.test_session_stop`

Request cancellation and bounded teardown for a structured test session.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `sessionId` - string - Structured test session identifier returned by test_session_start. Used by: test_session_status, test_session_stop.
- Optional params:
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_studio.run_test`

Legacy raw_luau diagnostic. Unavailable where the runner would inject Edit scripts. Use structured test_session_start.

- Tier: `pro`
- Route: `internal`
- Execution mode: `unspecified`
- Param aliases: none
- Required params:
  - `script` - string - Luau test body for the explicit legacy opt-in executionKind="raw_luau" path. The legacy runner is refused before writing any scripts to Edit. Used by: run_test only.
- Optional params:
  - `mode` - "play" | "run" - Playtest mode. "play" = Play mode (F5, default), "run" = Run mode (F8). Used by: play_start, run_test.
  - `test_name` - string - Optional report display name for the automated playtest run. Used by: run_test.
  - `timeout` - number - Timeout in seconds for the automated playtest run. Default: 60. Maximum: 300. Used by: run_test.
  - `testProfile` - StudioTestProfile - Optional Player Emulator test profile patch. Used by: test_profile_set, play_start, test_session_start, run_test.
  - `restoreAfterTest` - boolean - Restore the profile snapshot after the play session or automated test finishes. Defaults to true when testProfile is provided. Used by: play_start, test_session_start, run_test.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this call to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `manage_performance`

Measure an existing Studio test, compare saved runs, or inspect specific published sessions, servers and logs. Use manage_analytics for aggregate trends.

### `manage_performance.capabilities`

Explain supported targets or check the selected session agent without collecting a sample.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `sessionId` - string - Active WEPPY structured session ID, required with role for Studio measurements. For capabilities supply both or neither.
  - `role` - "client" | "server" - Use client for the single Play client, or server for the Play or Run server.
  - `clientId` - string - Optional Studio connection ID to check against the pinned session. This is not the Play client role.
  - `targetAlias` - string - Optional Studio alias to check against the pinned session.
  - `placeId` - number - Optional Place ID to check against the pinned session.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_performance.stats`

Read current role-specific timing, network rates, memory and instance counts. Rendering is client-only.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `sessionId` - string - Active WEPPY structured session ID, required with role for Studio measurements. For capabilities supply both or neither.
  - `role` - "client" | "server" - Use client for the single Play client, or server for the Play or Run server.
- Optional params:
  - `phase` - string - Optional short checkpoint label. Include to retain the summary in this test report. No labels containing personal information.
  - `clientId` - string - Optional Studio connection ID to check against the pinned session. This is not the Play client role.
  - `targetAlias` - string - Optional Studio alias to check against the pinned session.
  - `placeId` - number - Optional Place ID to check against the pinned session.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_performance.scene`

Read one bounded Scene Analysis breakdown for the running agent. Triangles require a Play client.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `sessionId` - string - Active WEPPY structured session ID, required with role for Studio measurements. For capabilities supply both or neither.
  - `role` - "client" | "server" - Use client for the single Play client, or server for the Play or Run server.
- Optional params:
  - `phase` - string - Optional short checkpoint label. Include to retain the summary in this test report. No labels containing personal information.
  - `view` - "triangles" | "instances" | "scripts" | "unparented" | "animation" | "audio" - Scene view. Client defaults to triangles (draw calls and triangles per render pass). Server defaults to instances. Memory views are scripts, animation and audio. Unparented counts retained instances.
  - `clientId` - string - Optional Studio connection ID to check against the pinned session. This is not the Play client role.
  - `targetAlias` - string - Optional Studio alias to check against the pinned session.
  - `placeId` - number - Optional Place ID to check against the pinned session.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_performance.sample`

Summarize Stats in a short interval. Includes per-metric sample counts and p95 for at least 20 values.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `sessionId` - string - Active WEPPY structured session ID, required with role for Studio measurements. For capabilities supply both or neither.
  - `role` - "client" | "server" - Use client for the single Play client, or server for the Play or Run server.
- Optional params:
  - `phase` - string - Optional short checkpoint label. Include to retain the summary in this test report. No labels containing personal information.
  - `durationMs` - integer - Observation duration in milliseconds. Default 1000.
  - `intervalMs` - integer - Requested sample interval in milliseconds, default 50. The agent collects at most 128 samples.
  - `clientId` - string - Optional Studio connection ID to check against the pinned session. This is not the Play client role.
  - `targetAlias` - string - Optional Studio alias to check against the pinned session.
  - `placeId` - number - Optional Place ID to check against the pinned session.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_performance.memory`

Read role-specific memory usage by engine tag and actual tracking status.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `sessionId` - string - Active WEPPY structured session ID, required with role for Studio measurements. For capabilities supply both or neither.
  - `role` - "client" | "server" - Use client for the single Play client, or server for the Play or Run server.
- Optional params:
  - `phase` - string - Optional short checkpoint label. Include to retain the summary in this test report. No labels containing personal information.
  - `clientId` - string - Optional Studio connection ID to check against the pinned session. This is not the Play client role.
  - `targetAlias` - string - Optional Studio alias to check against the pinned session.
  - `placeId` - number - Optional Place ID to check against the pinned session.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_performance.profile`

Read only new Studio process frames from an already active MicroProfiler capture. This never changes capture settings.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `sessionId` - string - Active WEPPY structured session ID, required with role for Studio measurements. For capabilities supply both or neither.
  - `role` - "client" | "server" - Use client for the single Play client, or server for the Play or Run server.
- Optional params:
  - `phase` - string - Optional short checkpoint label. Include to retain the summary in this test report. No labels containing personal information.
  - `durationMs` - integer - Observation duration in milliseconds. Default 1000.
  - `clientId` - string - Optional Studio connection ID to check against the pinned session. This is not the Play client role.
  - `targetAlias` - string - Optional Studio alias to check against the pinned session.
  - `placeId` - number - Optional Place ID to check against the pinned session.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_performance.list_runs`

List local test reports for an explicit published Place or a verified local copy.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `localCopyId` - string - Verified local test copy ID. A name or Place ID zero alone cannot identify a local report.
  - `clientId` - string - Optional Studio connection ID to check against the pinned session. This is not the Play client role.
  - `targetAlias` - string - Optional Studio alias to check against the pinned session.
  - `placeId` - number - Optional Place ID to check against the pinned session.
  - `limit` - integer - Maximum rows to return. Default 20.
  - `cursor` - string - Opaque nextCursor from list_runs in the same scope.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_performance.analyze_run`

Read saved performance summaries and test evidence from a single report.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `runId` - string - Saved run ID returned by list_runs or recordId from a structured test result.
- Optional params:
  - `localCopyId` - string - Verified local test copy ID. A name or Place ID zero alone cannot identify a local report.
  - `clientId` - string - Optional Studio connection ID to check against the pinned session. This is not the Play client role.
  - `targetAlias` - string - Optional Studio alias to check against the pinned session.
  - `placeId` - number - Optional Place ID to check against the pinned session.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_performance.compare_runs`

Compare one saved run to its baseline. Returns reasons when conditions, roles or evidence do not match.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `runId` - string - Saved run ID returned by list_runs or recordId from a structured test result.
  - `baselineRunId` - string - Reference run in the same verified scope as runId.
- Optional params:
  - `localCopyId` - string - Verified local test copy ID. A name or Place ID zero alone cannot identify a local report.
  - `clientId` - string - Optional Studio connection ID to check against the pinned session. This is not the Play client role.
  - `targetAlias` - string - Optional Studio alias to check against the pinned session.
  - `placeId` - number - Optional Place ID to check against the pinned session.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

### `manage_performance.live_sessions`

Query published session metadata with Roblox Open Cloud. Results cover at most the newest 500 matches. Capture flags indicate availability only.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Session searches need QueryPlaySessions access. Server and log reads need universe:read.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.
  - `profileId` - string - Optional existing Open Cloud credential profile ID. Never provide an API key.
  - `filters` - object - Optional Open Cloud filters for the last 31 days. Combine different fields with AND. Numeric bounds are inclusive.
  - `limit` - integer - Maximum rows to return. Default 20.

### `manage_performance.live_session`

Read one published session by GUID within the selected universe. The query covers the last 31 days.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Session searches need QueryPlaySessions access. Server and log reads need universe:read.
  - `playSessionId` - string - Roblox play session GUID from live_sessions.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.
  - `profileId` - string - Optional existing Open Cloud credential profile ID. Never provide an API key.

### `manage_performance.server_filters`

List available filters for an explicit published Place.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Session searches need QueryPlaySessions access. Server and log reads need universe:read.
  - `robloxPlaceId` - string - Published Roblox Place ID as a decimal string. Independent of the optional Studio authorization window.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `profileId` - string - Optional existing Open Cloud credential profile ID. Never provide an API key.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.
  - `filterField` - "EngineVersion" | "PlaceVersion" | "ServerRegion" | "ALL" - Server filter to discover.

### `manage_performance.servers`

List active or stopped jobs for a specific version. Time filters apply per page. Check serverLogTarget before requesting logs.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Session searches need QueryPlaySessions access. Server and log reads need universe:read.
  - `robloxPlaceId` - string - Published Roblox Place ID as a decimal string. Independent of the optional Studio authorization window.
  - `versionNumber` - string - Published Place version as a positive decimal string.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `profileId` - string - Optional existing Open Cloud credential profile ID. Never provide an API key.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.
  - `startTime` - string - RFC 3339 start timestamp. Use UTC for cross-source comparisons.
  - `endTime` - string - Inclusive RFC 3339 end timestamp for the server or log window.
  - `maxPageSize` - integer - Default 25. Use 1 to 100 for logs. Only servers supports 0 for the remote count.
  - `pageToken` - string - Use nextPageToken in the same project with the same target, authentication, filters and page size.
  - `orderBy` - "uptime" | "uptime desc" | "message_timestamp" | "message_timestamp desc" | "log_severity" | "log_severity desc" - Order servers by uptime. Order logs by timestamp or severity.
  - `status` - "active" | "shut_down" | "restarted" | "roblox_restarted" | "crashed" | "out_of_memory" | "moderated" | "pending" | "developer_restarted" | "unspecified" - Server state to request.

### `manage_performance.server_logs`

Read a bounded page of server logs for a specific published job and version. Keep sensitive log contents private.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Session searches need QueryPlaySessions access. Server and log reads need universe:read.
  - `robloxPlaceId` - string - Published Roblox Place ID as a decimal string. Independent of the optional Studio authorization window.
  - `versionNumber` - string - Published Place version as a positive decimal string.
  - `jobId` - string - Exact game server job GUID from servers or a verified live session.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `profileId` - string - Optional existing Open Cloud credential profile ID. Never provide an API key.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.
  - `startTime` - string - RFC 3339 start timestamp. Use UTC for cross-source comparisons.
  - `endTime` - string - Inclusive RFC 3339 end timestamp for the server or log window.
  - `maxPageSize` - integer - Default 25. Use 1 to 100 for logs. Only servers supports 0 for the remote count.
  - `pageToken` - string - Use nextPageToken in the same project with the same target, authentication, filters and page size.
  - `orderBy` - "uptime" | "uptime desc" | "message_timestamp" | "message_timestamp desc" | "log_severity" | "log_severity desc" - Order servers by uptime. Order logs by timestamp or severity.
  - `severities` - array<"output" | "info" | "warning" | "error"> - Log levels to include for the selected server or client session.

### `manage_performance.client_logs`

Read logs for the selected published client session on the specified job. Never infer a player or job from an alert.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Session searches need QueryPlaySessions access. Server and log reads need universe:read.
  - `robloxPlaceId` - string - Published Roblox Place ID as a decimal string. Independent of the optional Studio authorization window.
  - `jobId` - string - Exact game server job GUID from servers or a verified live session.
  - `playSessionId` - string - Roblox play session GUID from live_sessions.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `profileId` - string - Optional existing Open Cloud credential profile ID. Never provide an API key.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.
  - `versionNumber` - string - Published Place version as a positive decimal string.
  - `startTime` - string - RFC 3339 start timestamp. Use UTC for cross-source comparisons.
  - `endTime` - string - Inclusive RFC 3339 end timestamp for the server or log window.
  - `maxPageSize` - integer - Default 25. Use 1 to 100 for logs. Only servers supports 0 for the remote count.
  - `pageToken` - string - Use nextPageToken in the same project with the same target, authentication, filters and page size.
  - `orderBy` - "uptime" | "uptime desc" | "message_timestamp" | "message_timestamp desc" | "log_severity" | "log_severity desc" - Order servers by uptime. Order logs by timestamp or severity.
  - `severities` - array<"output" | "info" | "warning" | "error"> - Log levels to include for the selected server or client session.

## Tool: `manage_analytics`

Explore official Roblox metrics for a published experience. Query or compare time periods and read alerts. Use manage_performance for a single session or server.

### `manage_analytics.capabilities`

Explain available reads, permissions, limits, and how to choose an authentication provider. Works offline.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params: none

### `manage_analytics.metrics`

Discover supported metric IDs, units, retention windows, granularities and dimensions without reading game data.

- Tier: `basic`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params: none
- Optional params:
  - `category` - string - Filter the local catalog by category, such as retention, performance-stability, funnels or economy.
  - `metric` - string - Exact case-sensitive metric from metrics, or the alert metric for incidents.
  - `search` - string - Case-insensitive search within the local catalog.
  - `limit` - integer - Catalog page size 1 to 25 (default 10). For queries use only with None and a breakdown. For dimension_values use None or omit granularity.
  - `cursor` - string - The nextCursor from the same catalog search.

### `manage_analytics.dimension_values`

Discover values for dimensions such as Platform, FunnelName or CurrencyType in the chosen universe and interval.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Do not substitute a Place ID.
  - `metric` - string - Exact case-sensitive metric from metrics, or the alert metric for incidents.
  - `startTime` - string - RFC 3339 start timestamp. Use UTC for cross-source comparisons.
  - `endTime` - string - RFC 3339 end timestamp. Metric buckets are aligned to UTC.
  - `dimensions` - array<string> - Supported dimensions whose values to look up. Includes filter-only dimensions.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `profileId` - string - An existing Open Cloud profile ID for provider apiKey. Never include a key or token.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.
  - `granularity` - "OneMinute" | "HalfHour" | "OneHour" | "OneDay" | "OneWeek" | "OneMonth" | "None" - Select a bucket size supported by this metric. None requests a single aggregate.
  - `filter` - array<object> - Filters for this metric. Funnel queries require a FunnelName filter. Use dimension_values to find game-specific options.
  - `limit` - integer - Catalog page size 1 to 25 (default 10). For queries use only with None and a breakdown. For dimension_values use None or omit granularity.

### `manage_analytics.query`

Read one official indicator across a UTC interval. For totals choose None only when supported. Keep projected or missing values distinct.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Do not substitute a Place ID.
  - `metric` - string - Exact case-sensitive metric from metrics, or the alert metric for incidents.
  - `granularity` - "OneMinute" | "HalfHour" | "OneHour" | "OneDay" | "OneWeek" | "OneMonth" | "None" - Select a bucket size supported by this metric. None requests a single aggregate.
  - `startTime` - string - RFC 3339 start timestamp. Use UTC for cross-source comparisons.
  - `endTime` - string - RFC 3339 end timestamp. Metric buckets are aligned to UTC.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `profileId` - string - An existing Open Cloud profile ID for provider apiKey. Never include a key or token.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.
  - `breakdown` - array<string> - Dimensions to group by. Use filter-only names in filter instead.
  - `filter` - array<object> - Filters for this metric. Funnel queries require a FunnelName filter. Use dimension_values to find game-specific options.
  - `limit` - integer - Catalog page size 1 to 25 (default 10). For queries use only with None and a breakdown. For dimension_values use None or omit granularity.

### `manage_analytics.compare`

Compare completed UTC periods using the same filters, groups and aggregation. Returns reasons when a change cannot be established.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Do not substitute a Place ID.
  - `metric` - string - Exact case-sensitive metric from metrics, or the alert metric for incidents.
  - `granularity` - "OneMinute" | "HalfHour" | "OneHour" | "OneDay" | "OneWeek" | "OneMonth" | "None" - Select a bucket size supported by this metric. None requests a single aggregate.
  - `startTime` - string - RFC 3339 start timestamp. Use UTC for cross-source comparisons.
  - `endTime` - string - RFC 3339 end timestamp. Metric buckets are aligned to UTC.
  - `baselineStartTime` - string - Inclusive start of the reference period for compare.
  - `baselineEndTime` - string - Exclusive end of the reference period. Use matching whole buckets.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `profileId` - string - An existing Open Cloud profile ID for provider apiKey. Never include a key or token.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.
  - `breakdown` - array<string> - Dimensions to group by. Use filter-only names in filter instead.
  - `filter` - array<object> - Filters for this metric. Funnel queries require a FunnelName filter. Use dimension_values to find game-specific options.
  - `limit` - integer - Catalog page size 1 to 25 (default 10). For queries use only with None and a breakdown. For dimension_values use None or omit granularity.

### `manage_analytics.operation`

Check a pending dimension, metric or comparison request once. Reuse the same authentication provider, project, profile and Universe.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Do not substitute a Place ID.
  - `operationId` - string - Temporary WEPPY identifier returned when done is false. Omit original filters and never pass a URL.
- Optional params:
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.
  - `profileId` - string - An existing Open Cloud profile ID for provider apiKey. Never include a key or token.
  - `studioPlaceId` - string - Decimal Place ID to choose one published Studio window of this Universe for provider studio. This selects the authorizing window.

### `manage_analytics.alerts`

Read up to 20 current alerts with matchedInResponse and truncated. Requires an Open Cloud API key with analytics alert read access.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Do not substitute a Place ID.
- Optional params:
  - `profileId` - string - An existing Open Cloud profile ID for provider apiKey. Never include a key or token.
  - `alertIds` - array<string> - Positive decimal alert IDs.
  - `severities` - array<"SEV_0" | "SEV_1" | "SEV_2"> - Which alert severities to include.
  - `metrics` - array<string> - Filter configured alerts by exact metric names.
  - `firingStatus` - "OK" | "Firing" - Current alert state.
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.

### `manage_analytics.incidents`

Read alert occurrences and recoveries in the last 30 days and get a UTC window for a separate investigation. API key only.

- Tier: `pro`
- Route: `internal`
- Execution mode: `readonly`
- Param aliases: none
- Required params:
  - `universeId` - string - Published Roblox Universe ID as a positive decimal string. Do not substitute a Place ID.
  - `startTime` - string - RFC 3339 start timestamp. Use UTC for cross-source comparisons.
  - `endTime` - string - RFC 3339 end timestamp. Metric buckets are aligned to UTC.
- Optional params:
  - `profileId` - string - An existing Open Cloud profile ID for provider apiKey. Never include a key or token.
  - `alertIds` - array<string> - Positive decimal alert IDs.
  - `severities` - array<"SEV_0" | "SEV_1" | "SEV_2"> - Which alert severities to include.
  - `metric` - string - Exact case-sensitive metric from metrics, or the alert metric for incidents.
  - `provider` - "apiKey" | "studio" - Use the configured Open Cloud key by default. Select studio to use the official MCP permissions of an open published Place. No automatic switching.

## Tool: `batch_execute`

[PRO] Execute multiple commands in a single batch. Each command is an object with "tool" name and "args". Commands execute sequentially; optionally continue on error.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Required params:
  - `commands` - array<object> - Array of commands to execute sequentially. Each command specifies a tool name and its arguments.
- Optional params:
  - `stopOnError` - boolean - If true, stop executing remaining commands when one fails. Default: true.
  - `placeId` - number - Optional Studio target selector for the entire batch. Per-item selectors inside commands[].args are rejected.
  - `clientId` - string - Optional Studio target selector for the entire batch. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

## Tool: `execute_luau`

[PRO] Execute arbitrary Luau code in Roblox Studio sandbox. Blocked services: HttpService, DataStoreService, MessagingService. Cannot access CoreGui/CorePackages.

- Tier: `pro`
- Route: `plugin`
- Execution mode: `unspecified`
- Required params:
  - `source` - string - Luau source code to execute. The code runs in a sandboxed environment with access to game services (except blocked ones). Return values are serialized and sent back as the tool result.
- Optional params:
  - `contextId` - string - Optional execution context identifier. Used to continue an existing context for mutating actions.
  - `contextSummary` - ExecutionContextSummary - Optional structured execution context attached to this tool call.
  - `replayMetadata` - ExecutionReplayMetadata - Optional replay-ready metadata attached to this tool call.
  - `placeId` - number - Optional Studio target selector. When multiple Studio clients are connected, route this Luau execution to the active client for this Roblox placeId. If no matching active client exists, the call fails instead of falling back to another Place.
  - `clientId` - string - Optional Studio target selector. Routes this call to the exact connected WEPPY Plugin client. Takes precedence over targetAlias and placeId.
  - `targetAlias` - string - Optional Studio target selector. Routes this call to the connected WEPPY Studio target alias shown in Dashboard/Plugin, such as studio-1. Takes precedence over placeId.
  - `projectTarget` - ProjectTarget - Optional registered Studio target. Omit environmentId for all environments or pass null for unassigned only. All selectors must agree. Use manage_project to resolve first.

