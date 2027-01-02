# atlassian-jira

An unofficial interface for the Atlassian API. Not affiliated with or endorsed by Atlassian.

An unofficial interface for the Jira Cloud platform API as Swift contracts and types. Independent of Atlassian.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/atlassian-jira", branch: "main")`
- `.product(name: "Atlassian Jira", package: "atlassian-jira")`
- `.product(name: "Atlassian Jira HTTP Client", package: "atlassian-jira")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Atlassian Jira Test Support", package: "atlassian-jira")`

## Start

`swift run --traits Generator "Atlassian Jira Generator" generate --description Tests/Fixtures/swagger-v3.v3.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.

The client sends `X-Atlassian-Token: no-check` with every call, without which Jira refuses an upload; over a transport of your own, add it yourself.

## Products

- `Atlassian Jira` (library)
- `Atlassian Jira HTTP Client` (library)
- `Atlassian Jira Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch`

- `callAsFunction(_:)`: `POST /rest/api/3/agents/bulk/invoke/batch`

### `AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform`

- `callAsFunction(_:)`: `POST /rest/api/3/agents/bulk/invoke/uniform`

### `AtlassianJiraContracts1.Agents.Sessions.Search`

- `callAsFunction(_:)`: `POST /rest/api/3/agents/sessions/search`

### `AtlassianJiraContracts1.AnnouncementBanner`

- `get()`: `GET /rest/api/3/announcementBanner`
- `set(_:)`: `PUT /rest/api/3/announcementBanner`

### `AtlassianJiraContracts1.App.Field.Context.Configuration`

- `listFieldIdOrKey(fieldIdOrKey:_:)`: `GET /rest/api/3/app/field/{fieldIdOrKey}/context/configuration`
- `update(fieldIdOrKey:_:)`: `PUT /rest/api/3/app/field/{fieldIdOrKey}/context/configuration`

### `AtlassianJiraContracts1.App.Field.Context.Configuration.List`

- `callAsFunction(_:_:)`: `POST /rest/api/3/app/field/context/configuration/list`

### `AtlassianJiraContracts1.App.Field.Value`

- `update(_:_:)`: `POST /rest/api/3/app/field/value`
- `update(fieldIdOrKey:_:_:)`: `PUT /rest/api/3/app/field/{fieldIdOrKey}/value`

### `AtlassianJiraContracts1.ApplicationProperties`

- `list(_:)`: `GET /rest/api/3/application-properties`
- `set(id:_:)`: `PUT /rest/api/3/application-properties/{id}`

### `AtlassianJiraContracts1.ApplicationProperties.AdvancedSettings`

- `list()`: `GET /rest/api/3/application-properties/advanced-settings`

### `AtlassianJiraContracts1.Applicationrole`

- `list()`: `GET /rest/api/3/applicationrole`
- `get(key:)`: `GET /rest/api/3/applicationrole/{key}`

### `AtlassianJiraContracts1.Attachment`

- `get(id:)`: `GET /rest/api/3/attachment/{id}`
- `delete(id:)`: `DELETE /rest/api/3/attachment/{id}`

### `AtlassianJiraContracts1.Attachment.Content`

- `get(id:_:)`: `GET /rest/api/3/attachment/content/{id}`

### `AtlassianJiraContracts1.Attachment.Expand.Human`

- `get(id:)`: `GET /rest/api/3/attachment/{id}/expand/human`

### `AtlassianJiraContracts1.Attachment.Expand.Raw`

- `get(id:)`: `GET /rest/api/3/attachment/{id}/expand/raw`

### `AtlassianJiraContracts1.Attachment.Meta`

- `get()`: `GET /rest/api/3/attachment/meta`

### `AtlassianJiraContracts1.Attachment.Thumbnail`

- `get(id:_:)`: `GET /rest/api/3/attachment/thumbnail/{id}`

### `AtlassianJiraContracts1.Auditing.Record`

- `list(_:)`: `GET /rest/api/3/auditing/record`

### `AtlassianJiraContracts1.Avatar.System`

- `get(type:)`: `GET /rest/api/3/avatar/{type}/system`

### `AtlassianJiraContracts1.Bulk.Issues.Delete`

- `callAsFunction(_:)`: `POST /rest/api/3/bulk/issues/delete`

### `AtlassianJiraContracts1.Bulk.Issues.Fields`

- `get(_:)`: `GET /rest/api/3/bulk/issues/fields`
- `edit(_:)`: `POST /rest/api/3/bulk/issues/fields`

### `AtlassianJiraContracts1.Bulk.Issues.Move`

- `callAsFunction(_:)`: `POST /rest/api/3/bulk/issues/move`

### `AtlassianJiraContracts1.Bulk.Issues.Transition`

- `get(_:)`: `GET /rest/api/3/bulk/issues/transition`
- `callAsFunction(_:)`: `POST /rest/api/3/bulk/issues/transition`

### `AtlassianJiraContracts1.Bulk.Issues.Unwatch`

- `callAsFunction(_:)`: `POST /rest/api/3/bulk/issues/unwatch`

### `AtlassianJiraContracts1.Bulk.Issues.Watch`

- `callAsFunction(_:)`: `POST /rest/api/3/bulk/issues/watch`

### `AtlassianJiraContracts1.Bulk.Queue`

- `get(taskId:)`: `GET /rest/api/3/bulk/queue/{taskId}`

### `AtlassianJiraContracts1.Changelog.Bulkfetch`

- `callAsFunction(_:)`: `POST /rest/api/3/changelog/bulkfetch`

### `AtlassianJiraContracts1.ClassificationLevels`

- `list(_:)`: `GET /rest/api/3/classification-levels`

### `AtlassianJiraContracts1.Comment.List`

- `callAsFunction(_:_:)`: `POST /rest/api/3/comment/list`

### `AtlassianJiraContracts1.Comment.Properties`

- `list(commentId:)`: `GET /rest/api/3/comment/{commentId}/properties`
- `get(commentId:propertyKey:)`: `GET /rest/api/3/comment/{commentId}/properties/{propertyKey}`
- `set(commentId:propertyKey:_:)`: `PUT /rest/api/3/comment/{commentId}/properties/{propertyKey}`
- `delete(commentId:propertyKey:)`: `DELETE /rest/api/3/comment/{commentId}/properties/{propertyKey}`

### `AtlassianJiraContracts1.Component`

- `list(_:)`: `GET /rest/api/3/component`
- `create(_:)`: `POST /rest/api/3/component`
- `get(id:)`: `GET /rest/api/3/component/{id}`
- `update(id:_:)`: `PUT /rest/api/3/component/{id}`
- `delete(id:_:)`: `DELETE /rest/api/3/component/{id}`

### `AtlassianJiraContracts1.Component.RelatedIssueCounts`

- `get(id:)`: `GET /rest/api/3/component/{id}/relatedIssueCounts`

### `AtlassianJiraContracts1.Config.Fieldschemes`

- `list(_:)`: `GET /rest/api/3/config/fieldschemes`
- `create(_:)`: `POST /rest/api/3/config/fieldschemes`
- `get(id:)`: `GET /rest/api/3/config/fieldschemes/{id}`
- `update(id:_:)`: `PUT /rest/api/3/config/fieldschemes/{id}`
- `delete(id:)`: `DELETE /rest/api/3/config/fieldschemes/{id}`
- `clone(id:_:)`: `POST /rest/api/3/config/fieldschemes/{id}/clone`

### `AtlassianJiraContracts1.Config.Fieldschemes.Fields`

- `update(_:)`: `PUT /rest/api/3/config/fieldschemes/fields`
- `delete()`: `DELETE /rest/api/3/config/fieldschemes/fields`
- `list(id:_:)`: `GET /rest/api/3/config/fieldschemes/{id}/fields`

### `AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters`

- `update(_:)`: `PUT /rest/api/3/config/fieldschemes/fields/parameters`
- `delete()`: `DELETE /rest/api/3/config/fieldschemes/fields/parameters`
- `get(id:fieldId:)`: `GET /rest/api/3/config/fieldschemes/{id}/fields/{fieldId}/parameters`

### `AtlassianJiraContracts1.Config.Fieldschemes.Projects`

- `list(_:)`: `GET /rest/api/3/config/fieldschemes/projects`
- `update(_:)`: `PUT /rest/api/3/config/fieldschemes/projects`
- `list(id:_:)`: `GET /rest/api/3/config/fieldschemes/{id}/projects`

### `AtlassianJiraContracts1.Configuration`

- `get()`: `GET /rest/api/3/configuration`

### `AtlassianJiraContracts1.Configuration.Timetracking`

- `get()`: `GET /rest/api/3/configuration/timetracking`
- `set(_:)`: `PUT /rest/api/3/configuration/timetracking`

### `AtlassianJiraContracts1.Configuration.Timetracking.List`

- `callAsFunction()`: `GET /rest/api/3/configuration/timetracking/list`

### `AtlassianJiraContracts1.Configuration.Timetracking.Options`

- `get()`: `GET /rest/api/3/configuration/timetracking/options`
- `set(_:)`: `PUT /rest/api/3/configuration/timetracking/options`

### `AtlassianJiraContracts1.CustomFieldOption`

- `get(id:)`: `GET /rest/api/3/customFieldOption/{id}`

### `AtlassianJiraContracts1.Dashboard`

- `list(_:)`: `GET /rest/api/3/dashboard`
- `create(_:_:)`: `POST /rest/api/3/dashboard`
- `get(dashboardId:)`: `GET /rest/api/3/dashboard/{dashboardId}`
- `update(dashboardId:_:_:)`: `PUT /rest/api/3/dashboard/{dashboardId}`
- `delete(dashboardId:)`: `DELETE /rest/api/3/dashboard/{dashboardId}`
- `copy(dashboardId:_:_:)`: `POST /rest/api/3/dashboard/{dashboardId}/copy`

### `AtlassianJiraContracts1.Dashboard.Bulk.Edit`

- `callAsFunction(_:)`: `PUT /rest/api/3/dashboard/bulk/edit`

### `AtlassianJiraContracts1.Dashboard.Gadget`

- `list(dashboardId:_:)`: `GET /rest/api/3/dashboard/{dashboardId}/gadget`
- `add(dashboardId:_:)`: `POST /rest/api/3/dashboard/{dashboardId}/gadget`
- `update(dashboardId:gadgetId:_:)`: `PUT /rest/api/3/dashboard/{dashboardId}/gadget/{gadgetId}`
- `delete(dashboardId:gadgetId:)`: `DELETE /rest/api/3/dashboard/{dashboardId}/gadget/{gadgetId}`

### `AtlassianJiraContracts1.Dashboard.Gadgets`

- `list()`: `GET /rest/api/3/dashboard/gadgets`

### `AtlassianJiraContracts1.Dashboard.Items.Properties`

- `list(dashboardId:itemId:)`: `GET /rest/api/3/dashboard/{dashboardId}/items/{itemId}/properties`
- `get(dashboardId:itemId:propertyKey:)`: `GET /rest/api/3/dashboard/{dashboardId}/items/{itemId}/properties/{propertyKey}`
- `set(dashboardId:itemId:propertyKey:_:)`: `PUT /rest/api/3/dashboard/{dashboardId}/items/{itemId}/properties/{propertyKey}`
- `delete(dashboardId:itemId:propertyKey:)`: `DELETE /rest/api/3/dashboard/{dashboardId}/items/{itemId}/properties/{propertyKey}`

### `AtlassianJiraContracts1.Dashboard.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/dashboard/search`

### `AtlassianJiraContracts1.DataPolicy`

- `get()`: `GET /rest/api/3/data-policy`

### `AtlassianJiraContracts1.DataPolicy.Project`

- `list(_:)`: `GET /rest/api/3/data-policy/project`

### `AtlassianJiraContracts1.Events`

- `list()`: `GET /rest/api/3/events`

### `AtlassianJiraContracts1.Expression.Analyse`

- `callAsFunction(_:_:)`: `POST /rest/api/3/expression/analyse`

### `AtlassianJiraContracts1.Expression.Eval`

- `callAsFunction(_:_:)`: `POST /rest/api/3/expression/eval`

### `AtlassianJiraContracts1.Expression.Evaluate`

- `callAsFunction(_:_:)`: `POST /rest/api/3/expression/evaluate`

### `AtlassianJiraContracts1.Field`

- `list()`: `GET /rest/api/3/field`
- `create(_:)`: `POST /rest/api/3/field`
- `update(fieldId:_:)`: `PUT /rest/api/3/field/{fieldId}`
- `delete(fieldId:)`: `DELETE /rest/api/3/field/{fieldId}`
- `restore(fieldId:)`: `POST /rest/api/3/field/{fieldId}/restore`
- `trash(fieldId:)`: `POST /rest/api/3/field/{fieldId}/trash`

### `AtlassianJiraContracts1.Field.Association`

- `update(_:)`: `PUT /rest/api/3/field/association`
- `delete(_:)`: `DELETE /rest/api/3/field/association`

### `AtlassianJiraContracts1.Field.Association.Project`

- `list(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/association/project`

### `AtlassianJiraContracts1.Field.Context`

- `list(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/context`
- `create(fieldId:_:)`: `POST /rest/api/3/field/{fieldId}/context`
- `update(fieldId:contextId:_:)`: `PUT /rest/api/3/field/{fieldId}/context/{contextId}`
- `delete(fieldId:contextId:)`: `DELETE /rest/api/3/field/{fieldId}/context/{contextId}`

### `AtlassianJiraContracts1.Field.Context.DefaultValue`

- `list(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/context/defaultValue`
- `set(fieldId:_:)`: `PUT /rest/api/3/field/{fieldId}/context/defaultValue`

### `AtlassianJiraContracts1.Field.Context.DefaultValues`

- `list(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/context/defaultValues`
- `set(fieldId:_:)`: `PUT /rest/api/3/field/{fieldId}/context/defaultValues`

### `AtlassianJiraContracts1.Field.Context.Issuetype`

- `update(fieldId:contextId:_:)`: `PUT /rest/api/3/field/{fieldId}/context/{contextId}/issuetype`

### `AtlassianJiraContracts1.Field.Context.Issuetype.Remove`

- `callAsFunction(fieldId:contextId:_:)`: `POST /rest/api/3/field/{fieldId}/context/{contextId}/issuetype/remove`

### `AtlassianJiraContracts1.Field.Context.Issuetypemapping`

- `list(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/context/issuetypemapping`

### `AtlassianJiraContracts1.Field.Context.Mapping`

- `list(fieldId:_:_:)`: `POST /rest/api/3/field/{fieldId}/context/mapping`

### `AtlassianJiraContracts1.Field.Context.Option`

- `list(fieldId:contextId:_:)`: `GET /rest/api/3/field/{fieldId}/context/{contextId}/option`
- `create(fieldId:contextId:_:)`: `POST /rest/api/3/field/{fieldId}/context/{contextId}/option`
- `update(fieldId:contextId:_:)`: `PUT /rest/api/3/field/{fieldId}/context/{contextId}/option`
- `delete(fieldId:contextId:optionId:)`: `DELETE /rest/api/3/field/{fieldId}/context/{contextId}/option/{optionId}`

### `AtlassianJiraContracts1.Field.Context.Option.Issue`

- `delete(fieldId:contextId:optionId:_:)`: `DELETE /rest/api/3/field/{fieldId}/context/{contextId}/option/{optionId}/issue`

### `AtlassianJiraContracts1.Field.Context.Option.Move`

- `callAsFunction(fieldId:contextId:_:)`: `PUT /rest/api/3/field/{fieldId}/context/{contextId}/option/move`

### `AtlassianJiraContracts1.Field.Context.Project`

- `set(fieldId:contextId:_:)`: `PUT /rest/api/3/field/{fieldId}/context/{contextId}/project`

### `AtlassianJiraContracts1.Field.Context.Project.Remove`

- `callAsFunction(fieldId:contextId:_:)`: `POST /rest/api/3/field/{fieldId}/context/{contextId}/project/remove`

### `AtlassianJiraContracts1.Field.Context.Projectmapping`

- `list(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/context/projectmapping`

### `AtlassianJiraContracts1.Field.Contexts`

- `list(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/contexts`

### `AtlassianJiraContracts1.Field.Option`

- `list(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/option`
- `create(fieldId:_:)`: `POST /rest/api/3/field/{fieldId}/option`
- `get(fieldId:optionId:)`: `GET /rest/api/3/field/{fieldId}/option/{optionId}`
- `update(fieldId:optionId:_:)`: `PUT /rest/api/3/field/{fieldId}/option/{optionId}`
- `delete(fieldId:optionId:)`: `DELETE /rest/api/3/field/{fieldId}/option/{optionId}`

### `AtlassianJiraContracts1.Field.Option.Issue`

- `delete(fieldId:optionId:_:)`: `DELETE /rest/api/3/field/{fieldId}/option/{optionId}/issue`

### `AtlassianJiraContracts1.Field.Option.Suggestions.Edit`

- `callAsFunction(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/option/suggestions/edit`

### `AtlassianJiraContracts1.Field.Option.Suggestions.Search`

- `callAsFunction(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/option/suggestions/search`

### `AtlassianJiraContracts1.Field.Screens`

- `list(fieldId:_:)`: `GET /rest/api/3/field/{fieldId}/screens`

### `AtlassianJiraContracts1.Field.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/field/search`

### `AtlassianJiraContracts1.Field.Search.Trashed`

- `list(_:)`: `GET /rest/api/3/field/search/trashed`

### `AtlassianJiraContracts1.Fieldconfiguration`

- `list(_:)`: `GET /rest/api/3/fieldconfiguration`
- `create(_:)`: `POST /rest/api/3/fieldconfiguration`
- `update(id:_:)`: `PUT /rest/api/3/fieldconfiguration/{id}`
- `delete(id:)`: `DELETE /rest/api/3/fieldconfiguration/{id}`

### `AtlassianJiraContracts1.Fieldconfiguration.Fields`

- `list(id:_:)`: `GET /rest/api/3/fieldconfiguration/{id}/fields`
- `update(id:_:)`: `PUT /rest/api/3/fieldconfiguration/{id}/fields`

### `AtlassianJiraContracts1.Fieldconfigurationscheme`

- `list(_:)`: `GET /rest/api/3/fieldconfigurationscheme`
- `create(_:)`: `POST /rest/api/3/fieldconfigurationscheme`
- `update(id:_:)`: `PUT /rest/api/3/fieldconfigurationscheme/{id}`
- `delete(id:)`: `DELETE /rest/api/3/fieldconfigurationscheme/{id}`

### `AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping`

- `list(_:)`: `GET /rest/api/3/fieldconfigurationscheme/mapping`
- `set(id:_:)`: `PUT /rest/api/3/fieldconfigurationscheme/{id}/mapping`

### `AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Delete`

- `callAsFunction(id:_:)`: `POST /rest/api/3/fieldconfigurationscheme/{id}/mapping/delete`

### `AtlassianJiraContracts1.Fieldconfigurationscheme.Project`

- `list(_:)`: `GET /rest/api/3/fieldconfigurationscheme/project`
- `set(_:)`: `PUT /rest/api/3/fieldconfigurationscheme/project`

### `AtlassianJiraContracts2.Filter`

- `create(_:_:)`: `POST /rest/api/3/filter`
- `get(id:_:)`: `GET /rest/api/3/filter/{id}`
- `update(id:_:_:)`: `PUT /rest/api/3/filter/{id}`
- `delete(id:)`: `DELETE /rest/api/3/filter/{id}`

### `AtlassianJiraContracts2.Filter.Columns`

- `list(id:)`: `GET /rest/api/3/filter/{id}/columns`
- `set(id:_:)`: `PUT /rest/api/3/filter/{id}/columns`
- `delete(id:)`: `DELETE /rest/api/3/filter/{id}/columns`

### `AtlassianJiraContracts2.Filter.DefaultShareScope`

- `get()`: `GET /rest/api/3/filter/defaultShareScope`
- `set(_:)`: `PUT /rest/api/3/filter/defaultShareScope`

### `AtlassianJiraContracts2.Filter.Favourite`

- `list(_:)`: `GET /rest/api/3/filter/favourite`
- `set(id:_:)`: `PUT /rest/api/3/filter/{id}/favourite`
- `delete(id:_:)`: `DELETE /rest/api/3/filter/{id}/favourite`

### `AtlassianJiraContracts2.Filter.My`

- `list(_:)`: `GET /rest/api/3/filter/my`

### `AtlassianJiraContracts2.Filter.Owner`

- `update(id:_:)`: `PUT /rest/api/3/filter/{id}/owner`

### `AtlassianJiraContracts2.Filter.Permission`

- `list(id:)`: `GET /rest/api/3/filter/{id}/permission`
- `add(id:_:)`: `POST /rest/api/3/filter/{id}/permission`
- `get(id:permissionId:)`: `GET /rest/api/3/filter/{id}/permission/{permissionId}`
- `delete(id:permissionId:)`: `DELETE /rest/api/3/filter/{id}/permission/{permissionId}`

### `AtlassianJiraContracts2.Filter.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/filter/search`

### `AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async`

- `submit(_:)`: `POST /rest/api/3/forge/panel/action/bulk/async`

### `AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status`

- `read(_:)`: `POST /rest/api/3/forge/panel/action/bulk/status`

### `AtlassianJiraContracts2.Group`

- `get(_:)`: `GET /rest/api/3/group`
- `create(_:)`: `POST /rest/api/3/group`
- `delete(_:)`: `DELETE /rest/api/3/group`

### `AtlassianJiraContracts2.Group.Bulk`

- `list(_:)`: `GET /rest/api/3/group/bulk`

### `AtlassianJiraContracts2.Group.Member`

- `list(_:)`: `GET /rest/api/3/group/member`

### `AtlassianJiraContracts2.Group.User`

- `add(_:_:)`: `POST /rest/api/3/group/user`
- `delete(_:)`: `DELETE /rest/api/3/group/user`

### `AtlassianJiraContracts2.Groups.Picker`

- `callAsFunction(_:)`: `GET /rest/api/3/groups/picker`

### `AtlassianJiraContracts2.Groupuserpicker`

- `get(_:)`: `GET /rest/api/3/groupuserpicker`

### `AtlassianJiraContracts2.Instance.License`

- `get()`: `GET /rest/api/3/instance/license`

### `AtlassianJiraContracts2.InvalidJqlsAccessLog`

- `list(_:)`: `GET /rest/api/3/invalid-jqls-access-log`

### `AtlassianJiraContracts2.Issue`

- `create(_:_:)`: `POST /rest/api/3/issue`
- `get(issueIdOrKey:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}`
- `update(issueIdOrKey:_:_:)`: `PUT /rest/api/3/issue/{issueIdOrKey}`
- `delete(issueIdOrKey:_:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}`
- `attach(issueIdOrKey:_:)`: `POST /rest/api/3/issue/{issueIdOrKey}/attachments`
- `notify(issueIdOrKey:_:)`: `POST /rest/api/3/issue/{issueIdOrKey}/notify`

### `AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories`

- `get(issueIdOrKey:conversationId:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}/agents/sessions/{conversationId}/repositories`

### `AtlassianJiraContracts2.Issue.Archive`

- `matching(_:)`: `POST /rest/api/3/issue/archive`
- `callAsFunction(_:)`: `PUT /rest/api/3/issue/archive`

### `AtlassianJiraContracts2.Issue.Assignee`

- `set(issueIdOrKey:_:_:)`: `PUT /rest/api/3/issue/{issueIdOrKey}/assignee`

### `AtlassianJiraContracts2.Issue.Bulk`

- `create(_:_:)`: `POST /rest/api/3/issue/bulk`

### `AtlassianJiraContracts2.Issue.Bulkfetch`

- `callAsFunction(_:)`: `POST /rest/api/3/issue/bulkfetch`

### `AtlassianJiraContracts2.Issue.Changelog`

- `get(issueIdOrKey:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}/changelog`

### `AtlassianJiraContracts2.Issue.Changelog.List`

- `callAsFunction(issueIdOrKey:_:)`: `POST /rest/api/3/issue/{issueIdOrKey}/changelog/list`

### `AtlassianJiraContracts2.Issue.Comment`

- `list(issueIdOrKey:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}/comment`
- `add(issueIdOrKey:_:_:)`: `POST /rest/api/3/issue/{issueIdOrKey}/comment`
- `get(issueIdOrKey:id:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}/comment/{id}`
- `update(issueIdOrKey:id:_:_:)`: `PUT /rest/api/3/issue/{issueIdOrKey}/comment/{id}`
- `delete(issueIdOrKey:id:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}/comment/{id}`

### `AtlassianJiraContracts2.Issue.Createmeta`

- `get(_:)`: `GET /rest/api/3/issue/createmeta`

### `AtlassianJiraContracts2.Issue.Createmeta.Issuetypes`

- `list(projectIdOrKey:_:)`: `GET /rest/api/3/issue/createmeta/{projectIdOrKey}/issuetypes`
- `list(projectIdOrKey:issueTypeId:_:)`: `GET /rest/api/3/issue/createmeta/{projectIdOrKey}/issuetypes/{issueTypeId}`

### `AtlassianJiraContracts2.Issue.Editmeta`

- `get(issueIdOrKey:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}/editmeta`

### `AtlassianJiraContracts2.Issue.Limit.Adf.Report`

- `get(_:)`: `GET /rest/api/3/issue/limit/adf/report`

### `AtlassianJiraContracts2.Issue.Limit.Report`

- `get(_:)`: `GET /rest/api/3/issue/limit/report`

### `AtlassianJiraContracts2.Issue.Picker`

- `callAsFunction(_:)`: `GET /rest/api/3/issue/picker`

### `AtlassianJiraContracts2.Issue.Properties`

- `set(_:)`: `POST /rest/api/3/issue/properties`
- `update(propertyKey:_:)`: `PUT /rest/api/3/issue/properties/{propertyKey}`
- `delete(propertyKey:_:)`: `DELETE /rest/api/3/issue/properties/{propertyKey}`
- `list(issueIdOrKey:)`: `GET /rest/api/3/issue/{issueIdOrKey}/properties`
- `get(issueIdOrKey:propertyKey:)`: `GET /rest/api/3/issue/{issueIdOrKey}/properties/{propertyKey}`
- `set(issueIdOrKey:propertyKey:_:)`: `PUT /rest/api/3/issue/{issueIdOrKey}/properties/{propertyKey}`
- `delete(issueIdOrKey:propertyKey:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}/properties/{propertyKey}`

### `AtlassianJiraContracts2.Issue.Properties.Multi`

- `set(_:)`: `POST /rest/api/3/issue/properties/multi`

### `AtlassianJiraContracts2.Issue.Remotelink`

- `get(issueIdOrKey:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}/remotelink`
- `create(issueIdOrKey:_:)`: `POST /rest/api/3/issue/{issueIdOrKey}/remotelink`
- `delete(issueIdOrKey:_:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}/remotelink`
- `get(issueIdOrKey:linkId:)`: `GET /rest/api/3/issue/{issueIdOrKey}/remotelink/{linkId}`
- `update(issueIdOrKey:linkId:_:)`: `PUT /rest/api/3/issue/{issueIdOrKey}/remotelink/{linkId}`
- `delete(issueIdOrKey:linkId:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}/remotelink/{linkId}`

### `AtlassianJiraContracts2.Issue.Transitions`

- `list(issueIdOrKey:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}/transitions`
- `perform(issueIdOrKey:_:_:)`: `POST /rest/api/3/issue/{issueIdOrKey}/transitions`

### `AtlassianJiraContracts2.Issue.Unarchive`

- `callAsFunction(_:)`: `PUT /rest/api/3/issue/unarchive`

### `AtlassianJiraContracts2.Issue.Votes`

- `get(issueIdOrKey:)`: `GET /rest/api/3/issue/{issueIdOrKey}/votes`
- `add(issueIdOrKey:)`: `POST /rest/api/3/issue/{issueIdOrKey}/votes`
- `delete(issueIdOrKey:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}/votes`

### `AtlassianJiraContracts2.Issue.Watchers`

- `get(issueIdOrKey:)`: `GET /rest/api/3/issue/{issueIdOrKey}/watchers`
- `add(issueIdOrKey:_:)`: `POST /rest/api/3/issue/{issueIdOrKey}/watchers`
- `delete(issueIdOrKey:_:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}/watchers`

### `AtlassianJiraContracts2.Issue.Watching`

- `check(_:)`: `POST /rest/api/3/issue/watching`

### `AtlassianJiraContracts2.Issue.Worklog`

- `list(issueIdOrKey:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}/worklog`
- `add(issueIdOrKey:_:_:)`: `POST /rest/api/3/issue/{issueIdOrKey}/worklog`
- `delete(issueIdOrKey:_:_:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}/worklog`
- `get(issueIdOrKey:worklogId:_:)`: `GET /rest/api/3/issue/{issueIdOrKey}/worklog/{worklogId}`
- `update(issueIdOrKey:worklogId:_:_:)`: `PUT /rest/api/3/issue/{issueIdOrKey}/worklog/{worklogId}`
- `delete(issueIdOrKey:worklogId:_:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}/worklog/{worklogId}`

### `AtlassianJiraContracts2.Issue.Worklog.Move`

- `callAsFunction(issueIdOrKey:_:_:)`: `POST /rest/api/3/issue/{issueIdOrKey}/worklog/move`

### `AtlassianJiraContracts2.Issue.Worklog.Properties`

- `list(issueIdOrKey:worklogId:)`: `GET /rest/api/3/issue/{issueIdOrKey}/worklog/{worklogId}/properties`
- `get(issueIdOrKey:worklogId:propertyKey:)`: `GET /rest/api/3/issue/{issueIdOrKey}/worklog/{worklogId}/properties/{propertyKey}`
- `set(issueIdOrKey:worklogId:propertyKey:_:)`: `PUT /rest/api/3/issue/{issueIdOrKey}/worklog/{worklogId}/properties/{propertyKey}`
- `delete(issueIdOrKey:worklogId:propertyKey:)`: `DELETE /rest/api/3/issue/{issueIdOrKey}/worklog/{worklogId}/properties/{propertyKey}`

### `AtlassianJiraContracts2.IssueLink`

- `create(_:)`: `POST /rest/api/3/issueLink`
- `get(linkId:)`: `GET /rest/api/3/issueLink/{linkId}`
- `delete(linkId:)`: `DELETE /rest/api/3/issueLink/{linkId}`

### `AtlassianJiraContracts2.IssueLinkType`

- `list()`: `GET /rest/api/3/issueLinkType`
- `create(_:)`: `POST /rest/api/3/issueLinkType`
- `get(issueLinkTypeId:)`: `GET /rest/api/3/issueLinkType/{issueLinkTypeId}`
- `update(issueLinkTypeId:_:)`: `PUT /rest/api/3/issueLinkType/{issueLinkTypeId}`
- `delete(issueLinkTypeId:)`: `DELETE /rest/api/3/issueLinkType/{issueLinkTypeId}`

### `AtlassianJiraContracts2.Issues.Archive.Export`

- `callAsFunction(_:)`: `PUT /rest/api/3/issues/archive/export`

### `AtlassianJiraContracts2.Issuesecurityschemes`

- `list()`: `GET /rest/api/3/issuesecurityschemes`
- `create(_:)`: `POST /rest/api/3/issuesecurityschemes`
- `get(schemeId:)`: `GET /rest/api/3/issuesecurityschemes/{schemeId}`
- `update(schemeId:_:)`: `PUT /rest/api/3/issuesecurityschemes/{schemeId}`
- `delete(schemeId:)`: `DELETE /rest/api/3/issuesecurityschemes/{schemeId}`

### `AtlassianJiraContracts2.Issuesecurityschemes.Level`

- `list(_:)`: `GET /rest/api/3/issuesecurityschemes/level`
- `update(schemeId:_:)`: `PUT /rest/api/3/issuesecurityschemes/{schemeId}/level`
- `update(schemeId:levelId:_:)`: `PUT /rest/api/3/issuesecurityschemes/{schemeId}/level/{levelId}`
- `delete(schemeId:levelId:_:)`: `DELETE /rest/api/3/issuesecurityschemes/{schemeId}/level/{levelId}`

### `AtlassianJiraContracts2.Issuesecurityschemes.Level.Default`

- `set(_:)`: `PUT /rest/api/3/issuesecurityschemes/level/default`

### `AtlassianJiraContracts2.Issuesecurityschemes.Level.Member`

- `list(_:)`: `GET /rest/api/3/issuesecurityschemes/level/member`
- `update(schemeId:levelId:_:)`: `PUT /rest/api/3/issuesecurityschemes/{schemeId}/level/{levelId}/member`
- `delete(schemeId:levelId:memberId:)`: `DELETE /rest/api/3/issuesecurityschemes/{schemeId}/level/{levelId}/member/{memberId}`

### `AtlassianJiraContracts2.Issuesecurityschemes.Members`

- `list(schemeId:_:)`: `GET /rest/api/3/issuesecurityschemes/{schemeId}/members`

### `AtlassianJiraContracts2.Issuesecurityschemes.Project`

- `list(_:)`: `GET /rest/api/3/issuesecurityschemes/project`
- `update(_:)`: `PUT /rest/api/3/issuesecurityschemes/project`

### `AtlassianJiraContracts2.Issuesecurityschemes.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/issuesecurityschemes/search`

### `AtlassianJiraContracts2.Issuetype`

- `list()`: `GET /rest/api/3/issuetype`
- `create(_:)`: `POST /rest/api/3/issuetype`
- `get(issueTypeId:)`: `GET /rest/api/3/issuetype/{issueTypeId}`
- `update(issueTypeId:_:)`: `PUT /rest/api/3/issuetype/{issueTypeId}`
- `delete(issueTypeId:_:)`: `DELETE /rest/api/3/issuetype/{issueTypeId}`
- `loadAvatar(issueTypeId:_:_:)`: `POST /rest/api/3/issuetype/{issueTypeId}/avatar2`

### `AtlassianJiraContracts2.Issuetype.Alternatives`

- `list(issueTypeId:)`: `GET /rest/api/3/issuetype/{issueTypeId}/alternatives`

### `AtlassianJiraContracts2.Issuetype.Project`

- `list(_:)`: `GET /rest/api/3/issuetype/project`

### `AtlassianJiraContracts2.Issuetype.Properties`

- `list(issueTypeId:)`: `GET /rest/api/3/issuetype/{issueTypeId}/properties`
- `get(issueTypeId:propertyKey:)`: `GET /rest/api/3/issuetype/{issueTypeId}/properties/{propertyKey}`
- `set(issueTypeId:propertyKey:_:)`: `PUT /rest/api/3/issuetype/{issueTypeId}/properties/{propertyKey}`
- `delete(issueTypeId:propertyKey:)`: `DELETE /rest/api/3/issuetype/{issueTypeId}/properties/{propertyKey}`

### `AtlassianJiraContracts2.Issuetypescheme`

- `list(_:)`: `GET /rest/api/3/issuetypescheme`
- `create(_:)`: `POST /rest/api/3/issuetypescheme`
- `update(issueTypeSchemeId:_:)`: `PUT /rest/api/3/issuetypescheme/{issueTypeSchemeId}`
- `delete(issueTypeSchemeId:)`: `DELETE /rest/api/3/issuetypescheme/{issueTypeSchemeId}`

### `AtlassianJiraContracts2.Issuetypescheme.Issuetype`

- `update(issueTypeSchemeId:_:)`: `PUT /rest/api/3/issuetypescheme/{issueTypeSchemeId}/issuetype`
- `delete(issueTypeSchemeId:issueTypeId:)`: `DELETE /rest/api/3/issuetypescheme/{issueTypeSchemeId}/issuetype/{issueTypeId}`

### `AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move`

- `callAsFunction(issueTypeSchemeId:_:)`: `PUT /rest/api/3/issuetypescheme/{issueTypeSchemeId}/issuetype/move`

### `AtlassianJiraContracts2.Issuetypescheme.Mapping`

- `list(_:)`: `GET /rest/api/3/issuetypescheme/mapping`

### `AtlassianJiraContracts2.Issuetypescheme.Project`

- `list(_:)`: `GET /rest/api/3/issuetypescheme/project`
- `set(_:)`: `PUT /rest/api/3/issuetypescheme/project`

### `AtlassianJiraContracts2.Issuetypescreenscheme`

- `list(_:)`: `GET /rest/api/3/issuetypescreenscheme`
- `create(_:)`: `POST /rest/api/3/issuetypescreenscheme`
- `update(issueTypeScreenSchemeId:_:)`: `PUT /rest/api/3/issuetypescreenscheme/{issueTypeScreenSchemeId}`
- `delete(issueTypeScreenSchemeId:)`: `DELETE /rest/api/3/issuetypescreenscheme/{issueTypeScreenSchemeId}`

### `AtlassianJiraContracts2.Issuetypescreenscheme.Mapping`

- `list(_:)`: `GET /rest/api/3/issuetypescreenscheme/mapping`
- `update(issueTypeScreenSchemeId:_:)`: `PUT /rest/api/3/issuetypescreenscheme/{issueTypeScreenSchemeId}/mapping`

### `AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default`

- `update(issueTypeScreenSchemeId:_:)`: `PUT /rest/api/3/issuetypescreenscheme/{issueTypeScreenSchemeId}/mapping/default`

### `AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Remove`

- `callAsFunction(issueTypeScreenSchemeId:_:)`: `POST /rest/api/3/issuetypescreenscheme/{issueTypeScreenSchemeId}/mapping/remove`

### `AtlassianJiraContracts2.Issuetypescreenscheme.Project`

- `list(_:)`: `GET /rest/api/3/issuetypescreenscheme/project`
- `set(_:)`: `PUT /rest/api/3/issuetypescreenscheme/project`
- `list(issueTypeScreenSchemeId:_:)`: `GET /rest/api/3/issuetypescreenscheme/{issueTypeScreenSchemeId}/project`

### `AtlassianJiraContracts2.Jql.Autocompletedata`

- `get()`: `GET /rest/api/3/jql/autocompletedata`
- `post(_:)`: `POST /rest/api/3/jql/autocompletedata`

### `AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions`

- `get(_:)`: `GET /rest/api/3/jql/autocompletedata/suggestions`

### `AtlassianJiraContracts2.Jql.Function.Computation`

- `list(_:)`: `GET /rest/api/3/jql/function/computation`
- `update(_:_:)`: `POST /rest/api/3/jql/function/computation`

### `AtlassianJiraContracts2.Jql.Function.Computation.Search`

- `callAsFunction(_:_:)`: `POST /rest/api/3/jql/function/computation/search`

### `AtlassianJiraContracts2.Jql.Match`

- `callAsFunction(_:)`: `POST /rest/api/3/jql/match`

### `AtlassianJiraContracts2.Jql.Parse`

- `callAsFunction(_:_:)`: `POST /rest/api/3/jql/parse`

### `AtlassianJiraContracts2.Jql.Pdcleaner`

- `callAsFunction(_:)`: `POST /rest/api/3/jql/pdcleaner`

### `AtlassianJiraContracts2.Jql.Sanitize`

- `callAsFunction(_:)`: `POST /rest/api/3/jql/sanitize`

### `AtlassianJiraContracts3.Label`

- `list(_:)`: `GET /rest/api/3/label`

### `AtlassianJiraContracts3.License.ApproximateLicenseCount`

- `get()`: `GET /rest/api/3/license/approximateLicenseCount`

### `AtlassianJiraContracts3.License.ApproximateLicenseCount.ProductValue`

- `get(applicationKey:)`: `GET /rest/api/3/license/approximateLicenseCount/product/{applicationKey}`

### `AtlassianJiraContracts3.Mypermissions`

- `get(_:)`: `GET /rest/api/3/mypermissions`

### `AtlassianJiraContracts3.Mypreferences`

- `get(_:)`: `GET /rest/api/3/mypreferences`
- `set(_:_:)`: `PUT /rest/api/3/mypreferences`
- `delete(_:)`: `DELETE /rest/api/3/mypreferences`

### `AtlassianJiraContracts3.Mypreferences.Locale`

- `get()`: `GET /rest/api/3/mypreferences/locale`
- `set(_:)`: `PUT /rest/api/3/mypreferences/locale`

### `AtlassianJiraContracts3.Myself`

- `get(_:)`: `GET /rest/api/3/myself`

### `AtlassianJiraContracts3.Notificationscheme`

- `list(_:)`: `GET /rest/api/3/notificationscheme`
- `create(_:)`: `POST /rest/api/3/notificationscheme`
- `get(notificationSchemeId:_:)`: `GET /rest/api/3/notificationscheme/{notificationSchemeId}`
- `update(notificationSchemeId:_:)`: `PUT /rest/api/3/notificationscheme/{notificationSchemeId}`
- `delete(notificationSchemeId:)`: `DELETE /rest/api/3/notificationscheme/{notificationSchemeId}`

### `AtlassianJiraContracts3.Notificationscheme.Notification`

- `delete(notificationSchemeId:notificationId:)`: `DELETE /rest/api/3/notificationscheme/{notificationSchemeId}/notification/{notificationId}`
- `update(notificationSchemeId:_:)`: `PUT /rest/api/3/notificationscheme/{notificationSchemeId}/notification`

### `AtlassianJiraContracts3.Notificationscheme.Project`

- `list(_:)`: `GET /rest/api/3/notificationscheme/project`

### `AtlassianJiraContracts3.Permissions`

- `get()`: `GET /rest/api/3/permissions`

### `AtlassianJiraContracts3.Permissions.Check`

- `callAsFunction(_:)`: `POST /rest/api/3/permissions/check`

### `AtlassianJiraContracts3.Permissions.Project`

- `permitted(_:)`: `POST /rest/api/3/permissions/project`

### `AtlassianJiraContracts3.Permissionscheme`

- `list(_:)`: `GET /rest/api/3/permissionscheme`
- `create(_:_:)`: `POST /rest/api/3/permissionscheme`
- `get(schemeId:_:)`: `GET /rest/api/3/permissionscheme/{schemeId}`
- `update(schemeId:_:_:)`: `PUT /rest/api/3/permissionscheme/{schemeId}`
- `delete(schemeId:)`: `DELETE /rest/api/3/permissionscheme/{schemeId}`

### `AtlassianJiraContracts3.Permissionscheme.Permission`

- `list(schemeId:_:)`: `GET /rest/api/3/permissionscheme/{schemeId}/permission`
- `create(schemeId:_:_:)`: `POST /rest/api/3/permissionscheme/{schemeId}/permission`
- `get(schemeId:permissionId:_:)`: `GET /rest/api/3/permissionscheme/{schemeId}/permission/{permissionId}`
- `delete(schemeId:permissionId:)`: `DELETE /rest/api/3/permissionscheme/{schemeId}/permission/{permissionId}`

### `AtlassianJiraContracts3.Plans.Plan`

- `list(_:)`: `GET /rest/api/3/plans/plan`
- `create(_:_:)`: `POST /rest/api/3/plans/plan`
- `get(planId:_:)`: `GET /rest/api/3/plans/plan/{planId}`
- `update(planId:_:_:)`: `PUT /rest/api/3/plans/plan/{planId}`
- `duplicate(planId:_:)`: `POST /rest/api/3/plans/plan/{planId}/duplicate`

### `AtlassianJiraContracts3.Plans.Plan.Archive`

- `callAsFunction(planId:)`: `PUT /rest/api/3/plans/plan/{planId}/archive`

### `AtlassianJiraContracts3.Plans.Plan.Team`

- `list(planId:_:)`: `GET /rest/api/3/plans/plan/{planId}/team`

### `AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue`

- `add(planId:_:)`: `POST /rest/api/3/plans/plan/{planId}/team/atlassian`
- `get(planId:atlassianTeamId:)`: `GET /rest/api/3/plans/plan/{planId}/team/atlassian/{atlassianTeamId}`
- `update(planId:atlassianTeamId:_:)`: `PUT /rest/api/3/plans/plan/{planId}/team/atlassian/{atlassianTeamId}`
- `delete(planId:atlassianTeamId:)`: `DELETE /rest/api/3/plans/plan/{planId}/team/atlassian/{atlassianTeamId}`

### `AtlassianJiraContracts3.Plans.Plan.Team.Planonly`

- `create(planId:_:)`: `POST /rest/api/3/plans/plan/{planId}/team/planonly`
- `get(planId:planOnlyTeamId:)`: `GET /rest/api/3/plans/plan/{planId}/team/planonly/{planOnlyTeamId}`
- `update(planId:planOnlyTeamId:_:)`: `PUT /rest/api/3/plans/plan/{planId}/team/planonly/{planOnlyTeamId}`
- `delete(planId:planOnlyTeamId:)`: `DELETE /rest/api/3/plans/plan/{planId}/team/planonly/{planOnlyTeamId}`

### `AtlassianJiraContracts3.Plans.Plan.Trash`

- `callAsFunction(planId:)`: `PUT /rest/api/3/plans/plan/{planId}/trash`

### `AtlassianJiraContracts3.Policies`

- `list(_:)`: `GET /rest/api/3/policies`
- `apply(policyId:_:)`: `POST /rest/api/3/policies/{policyId}/apply`
- `remove(policyId:_:)`: `POST /rest/api/3/policies/{policyId}/remove`

### `AtlassianJiraContracts3.Policies.Project`

- `list(projectIdOrKey:)`: `GET /rest/api/3/policies/project/{projectIdOrKey}`
- `validate(projectIdOrKey:_:)`: `POST /rest/api/3/policies/project/{projectIdOrKey}/validate`

### `AtlassianJiraContracts3.Policies.Project.Policies`

- `set(projectIdOrKey:_:)`: `PUT /rest/api/3/policies/project/{projectIdOrKey}/policies`

### `AtlassianJiraContracts3.Policies.Project.Rules`

- `list(projectIdOrKey:_:)`: `GET /rest/api/3/policies/project/{projectIdOrKey}/rules`

### `AtlassianJiraContracts3.Priority`

- `list()`: `GET /rest/api/3/priority`
- `create(_:)`: `POST /rest/api/3/priority`
- `get(id:)`: `GET /rest/api/3/priority/{id}`
- `update(id:_:)`: `PUT /rest/api/3/priority/{id}`
- `delete(id:)`: `DELETE /rest/api/3/priority/{id}`

### `AtlassianJiraContracts3.Priority.Default`

- `set(_:)`: `PUT /rest/api/3/priority/default`

### `AtlassianJiraContracts3.Priority.Move`

- `callAsFunction(_:)`: `PUT /rest/api/3/priority/move`

### `AtlassianJiraContracts3.Priority.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/priority/search`

### `AtlassianJiraContracts3.Priorityscheme`

- `list(_:)`: `GET /rest/api/3/priorityscheme`
- `create(_:)`: `POST /rest/api/3/priorityscheme`
- `update(schemeId:_:)`: `PUT /rest/api/3/priorityscheme/{schemeId}`
- `delete(schemeId:)`: `DELETE /rest/api/3/priorityscheme/{schemeId}`

### `AtlassianJiraContracts3.Priorityscheme.Mappings`

- `callAsFunction(_:)`: `POST /rest/api/3/priorityscheme/mappings`

### `AtlassianJiraContracts3.Priorityscheme.Priorities`

- `list(schemeId:_:)`: `GET /rest/api/3/priorityscheme/{schemeId}/priorities`

### `AtlassianJiraContracts3.Priorityscheme.Priorities.Available`

- `list(_:)`: `GET /rest/api/3/priorityscheme/priorities/available`

### `AtlassianJiraContracts3.Priorityscheme.Projects`

- `list(schemeId:_:)`: `GET /rest/api/3/priorityscheme/{schemeId}/projects`

### `AtlassianJiraContracts3.Project`

- `list(_:)`: `GET /rest/api/3/project`
- `create(_:)`: `POST /rest/api/3/project`
- `get(projectIdOrKey:_:)`: `GET /rest/api/3/project/{projectIdOrKey}`
- `update(projectIdOrKey:_:_:)`: `PUT /rest/api/3/project/{projectIdOrKey}`
- `delete(projectIdOrKey:_:)`: `DELETE /rest/api/3/project/{projectIdOrKey}`
- `archive(projectIdOrKey:)`: `POST /rest/api/3/project/{projectIdOrKey}/archive`
- `loadAvatar(projectIdOrKey:_:_:)`: `POST /rest/api/3/project/{projectIdOrKey}/avatar2`
- `delete(projectIdOrKey:)`: `POST /rest/api/3/project/{projectIdOrKey}/delete`
- `restore(projectIdOrKey:)`: `POST /rest/api/3/project/{projectIdOrKey}/restore`

### `AtlassianJiraContracts3.Project.Avatar`

- `update(projectIdOrKey:_:)`: `PUT /rest/api/3/project/{projectIdOrKey}/avatar`
- `delete(projectIdOrKey:id:)`: `DELETE /rest/api/3/project/{projectIdOrKey}/avatar/{id}`

### `AtlassianJiraContracts3.Project.Avatars`

- `get(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/avatars`

### `AtlassianJiraContracts3.Project.ClassificationConfig`

- `get(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/classification-config`

### `AtlassianJiraContracts3.Project.ClassificationLevel.Default`

- `get(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/classification-level/default`
- `update(projectIdOrKey:_:)`: `PUT /rest/api/3/project/{projectIdOrKey}/classification-level/default`
- `delete(projectIdOrKey:)`: `DELETE /rest/api/3/project/{projectIdOrKey}/classification-level/default`

### `AtlassianJiraContracts3.Project.Component`

- `list(projectIdOrKey:_:)`: `GET /rest/api/3/project/{projectIdOrKey}/component`

### `AtlassianJiraContracts3.Project.Components`

- `list(projectIdOrKey:_:)`: `GET /rest/api/3/project/{projectIdOrKey}/components`

### `AtlassianJiraContracts3.Project.Email`

- `get(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/email`
- `update(projectIdOrKey:_:)`: `PUT /rest/api/3/project/{projectIdOrKey}/email`

### `AtlassianJiraContracts3.Project.Features`

- `list(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/features`
- `update(projectIdOrKey:featureKey:_:)`: `PUT /rest/api/3/project/{projectIdOrKey}/features/{featureKey}`

### `AtlassianJiraContracts3.Project.Hierarchy`

- `get(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/hierarchy`

### `AtlassianJiraContracts3.Project.Issuesecuritylevelscheme`

- `get(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/issuesecuritylevelscheme`

### `AtlassianJiraContracts3.Project.Notificationscheme`

- `get(projectIdOrKey:_:)`: `GET /rest/api/3/project/{projectIdOrKey}/notificationscheme`

### `AtlassianJiraContracts3.Project.Permissionscheme`

- `get(projectIdOrKey:_:)`: `GET /rest/api/3/project/{projectIdOrKey}/permissionscheme`
- `set(projectIdOrKey:_:_:)`: `PUT /rest/api/3/project/{projectIdOrKey}/permissionscheme`

### `AtlassianJiraContracts3.Project.Properties`

- `list(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/properties`
- `get(projectIdOrKey:propertyKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/properties/{propertyKey}`
- `set(projectIdOrKey:propertyKey:_:)`: `PUT /rest/api/3/project/{projectIdOrKey}/properties/{propertyKey}`
- `delete(projectIdOrKey:propertyKey:)`: `DELETE /rest/api/3/project/{projectIdOrKey}/properties/{propertyKey}`

### `AtlassianJiraContracts3.Project.Recent`

- `list(_:)`: `GET /rest/api/3/project/recent`

### `AtlassianJiraContracts3.Project.Role`

- `get(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/role`
- `get(projectIdOrKey:id:_:)`: `GET /rest/api/3/project/{projectIdOrKey}/role/{id}`
- `add(projectIdOrKey:id:_:)`: `POST /rest/api/3/project/{projectIdOrKey}/role/{id}`
- `set(projectIdOrKey:id:_:)`: `PUT /rest/api/3/project/{projectIdOrKey}/role/{id}`
- `delete(projectIdOrKey:id:_:)`: `DELETE /rest/api/3/project/{projectIdOrKey}/role/{id}`

### `AtlassianJiraContracts3.Project.Roledetails`

- `list(projectIdOrKey:_:)`: `GET /rest/api/3/project/{projectIdOrKey}/roledetails`

### `AtlassianJiraContracts3.Project.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/project/search`

### `AtlassianJiraContracts3.Project.Securitylevel`

- `list(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/securitylevel`

### `AtlassianJiraContracts3.Project.Statuses`

- `list(projectIdOrKey:)`: `GET /rest/api/3/project/{projectIdOrKey}/statuses`

### `AtlassianJiraContracts3.Project.TypeValue`

- `list()`: `GET /rest/api/3/project/type`
- `get(projectTypeKey:)`: `GET /rest/api/3/project/type/{projectTypeKey}`

### `AtlassianJiraContracts3.Project.TypeValue.Accessible`

- `list()`: `GET /rest/api/3/project/type/accessible`
- `get(projectTypeKey:)`: `GET /rest/api/3/project/type/{projectTypeKey}/accessible`

### `AtlassianJiraContracts3.Project.Version`

- `list(projectIdOrKey:_:)`: `GET /rest/api/3/project/{projectIdOrKey}/version`

### `AtlassianJiraContracts3.Project.Versions`

- `list(projectIdOrKey:_:)`: `GET /rest/api/3/project/{projectIdOrKey}/versions`

### `AtlassianJiraContracts3.ProjectCategory`

- `list()`: `GET /rest/api/3/projectCategory`
- `create(_:)`: `POST /rest/api/3/projectCategory`
- `get(id:)`: `GET /rest/api/3/projectCategory/{id}`
- `update(id:_:)`: `PUT /rest/api/3/projectCategory/{id}`
- `delete(id:)`: `DELETE /rest/api/3/projectCategory/{id}`

### `AtlassianJiraContracts3.ProjectTemplate`

- `create(_:)`: `POST /rest/api/3/project-template`

### `AtlassianJiraContracts3.ProjectTemplate.EditTemplate`

- `callAsFunction(_:)`: `PUT /rest/api/3/project-template/edit-template`

### `AtlassianJiraContracts3.ProjectTemplate.LiveTemplate`

- `get(_:)`: `GET /rest/api/3/project-template/live-template`

### `AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate`

- `callAsFunction(_:)`: `DELETE /rest/api/3/project-template/remove-template`

### `AtlassianJiraContracts3.ProjectTemplate.SaveTemplate`

- `callAsFunction(_:)`: `POST /rest/api/3/project-template/save-template`

### `AtlassianJiraContracts3.Projects.Fields`

- `list(_:)`: `GET /rest/api/3/projects/fields`

### `AtlassianJiraContracts3.Projectvalidate.Key`

- `get(_:)`: `GET /rest/api/3/projectvalidate/key`

### `AtlassianJiraContracts3.Projectvalidate.ValidProjectKey`

- `get(_:)`: `GET /rest/api/3/projectvalidate/validProjectKey`

### `AtlassianJiraContracts3.Projectvalidate.ValidProjectName`

- `get(_:)`: `GET /rest/api/3/projectvalidate/validProjectName`

### `AtlassianJiraContracts3.Redact`

- `create(_:)`: `POST /rest/api/3/redact`

### `AtlassianJiraContracts3.Redact.Status`

- `get(jobId:)`: `GET /rest/api/3/redact/status/{jobId}`

### `AtlassianJiraContracts3.Resolution`

- `list()`: `GET /rest/api/3/resolution`
- `create(_:)`: `POST /rest/api/3/resolution`
- `get(id:)`: `GET /rest/api/3/resolution/{id}`
- `update(id:_:)`: `PUT /rest/api/3/resolution/{id}`
- `delete(id:_:)`: `DELETE /rest/api/3/resolution/{id}`

### `AtlassianJiraContracts3.Resolution.Default`

- `set(_:)`: `PUT /rest/api/3/resolution/default`

### `AtlassianJiraContracts3.Resolution.Move`

- `callAsFunction(_:)`: `PUT /rest/api/3/resolution/move`

### `AtlassianJiraContracts3.Resolution.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/resolution/search`

### `AtlassianJiraContracts3.Role`

- `list()`: `GET /rest/api/3/role`
- `create(_:)`: `POST /rest/api/3/role`
- `get(id:)`: `GET /rest/api/3/role/{id}`
- `update(id:_:)`: `POST /rest/api/3/role/{id}`
- `replace(id:_:)`: `PUT /rest/api/3/role/{id}`
- `delete(id:_:)`: `DELETE /rest/api/3/role/{id}`

### `AtlassianJiraContracts3.Role.Actors`

- `get(id:)`: `GET /rest/api/3/role/{id}/actors`
- `add(id:_:)`: `POST /rest/api/3/role/{id}/actors`
- `delete(id:_:)`: `DELETE /rest/api/3/role/{id}/actors`

### `AtlassianJiraContracts3.Screens`

- `list(_:)`: `GET /rest/api/3/screens`
- `create(_:)`: `POST /rest/api/3/screens`
- `update(screenId:_:)`: `PUT /rest/api/3/screens/{screenId}`
- `delete(screenId:)`: `DELETE /rest/api/3/screens/{screenId}`

### `AtlassianJiraContracts3.Screens.AddToDefault`

- `add(fieldId:)`: `POST /rest/api/3/screens/addToDefault/{fieldId}`

### `AtlassianJiraContracts3.Screens.AvailableFields`

- `list(screenId:)`: `GET /rest/api/3/screens/{screenId}/availableFields`

### `AtlassianJiraContracts3.Screens.Tabs`

- `get(_:)`: `GET /rest/api/3/screens/tabs`
- `list(screenId:_:)`: `GET /rest/api/3/screens/{screenId}/tabs`
- `add(screenId:_:)`: `POST /rest/api/3/screens/{screenId}/tabs`
- `update(screenId:tabId:_:)`: `PUT /rest/api/3/screens/{screenId}/tabs/{tabId}`
- `delete(screenId:tabId:)`: `DELETE /rest/api/3/screens/{screenId}/tabs/{tabId}`

### `AtlassianJiraContracts3.Screens.Tabs.Fields`

- `list(screenId:tabId:_:)`: `GET /rest/api/3/screens/{screenId}/tabs/{tabId}/fields`
- `add(screenId:tabId:_:_:)`: `POST /rest/api/3/screens/{screenId}/tabs/{tabId}/fields`
- `delete(screenId:tabId:id:)`: `DELETE /rest/api/3/screens/{screenId}/tabs/{tabId}/fields/{id}`
- `move(screenId:tabId:id:_:)`: `POST /rest/api/3/screens/{screenId}/tabs/{tabId}/fields/{id}/move`

### `AtlassianJiraContracts3.Screens.Tabs.Move`

- `apply(screenId:tabId:pos:)`: `POST /rest/api/3/screens/{screenId}/tabs/{tabId}/move/{pos}`

### `AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties`

- `list(addonKey:)`: `GET /rest/atlassian-connect/1/addons/{addonKey}/properties`
- `get(addonKey:propertyKey:)`: `GET /rest/atlassian-connect/1/addons/{addonKey}/properties/{propertyKey}`
- `update(addonKey:propertyKey:_:)`: `PUT /rest/atlassian-connect/1/addons/{addonKey}/properties/{propertyKey}`
- `delete(addonKey:propertyKey:)`: `DELETE /rest/atlassian-connect/1/addons/{addonKey}/properties/{propertyKey}`

### `AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic`

- `list()`: `GET /rest/atlassian-connect/1/app/module/dynamic`
- `create(_:)`: `POST /rest/atlassian-connect/1/app/module/dynamic`
- `delete(_:)`: `DELETE /rest/atlassian-connect/1/app/module/dynamic`

### `AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field`

- `update(_:_:)`: `PUT /rest/atlassian-connect/1/migration/field`

### `AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties`

- `update(entityType:_:_:)`: `PUT /rest/atlassian-connect/1/migration/properties/{entityType}`

### `AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task`

- `get(connectKey:jiraIssueFieldsKey:)`: `GET /rest/atlassian-connect/1/migration/{connectKey}/{jiraIssueFieldsKey}/task`
- `create(connectKey:jiraIssueFieldsKey:_:)`: `POST /rest/atlassian-connect/1/migration/{connectKey}/{jiraIssueFieldsKey}/task`

### `AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search`

- `callAsFunction(_:_:)`: `POST /rest/atlassian-connect/1/migration/workflow/rule/search`

### `AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry`

- `list(_:)`: `GET /rest/atlassian-connect/1/service-registry`

### `AtlassianJiraContracts4.Rest.Forge.V1.App.Properties`

- `list()`: `GET /rest/forge/1/app/properties`
- `get(propertyKey:)`: `GET /rest/forge/1/app/properties/{propertyKey}`
- `update(propertyKey:_:)`: `PUT /rest/forge/1/app/properties/{propertyKey}`
- `delete(propertyKey:)`: `DELETE /rest/forge/1/app/properties/{propertyKey}`

### `AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk`

- `read(_:)`: `POST /rest/internal/api/latest/worklog/bulk`

### `AtlassianJiraContracts4.Screenscheme`

- `list(_:)`: `GET /rest/api/3/screenscheme`
- `create(_:)`: `POST /rest/api/3/screenscheme`
- `update(screenSchemeId:_:)`: `PUT /rest/api/3/screenscheme/{screenSchemeId}`
- `delete(screenSchemeId:)`: `DELETE /rest/api/3/screenscheme/{screenSchemeId}`

### `AtlassianJiraContracts4.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/search`
- `post(_:)`: `POST /rest/api/3/search`

### `AtlassianJiraContracts4.Search.ApproximateCount`

- `callAsFunction(_:)`: `POST /rest/api/3/search/approximate-count`

### `AtlassianJiraContracts4.Search.Jql`

- `callAsFunction(_:)`: `GET /rest/api/3/search/jql`
- `post(_:)`: `POST /rest/api/3/search/jql`

### `AtlassianJiraContracts4.Securitylevel`

- `get(id:)`: `GET /rest/api/3/securitylevel/{id}`

### `AtlassianJiraContracts4.ServerInfo`

- `get()`: `GET /rest/api/3/serverInfo`

### `AtlassianJiraContracts4.Settings.Columns`

- `list()`: `GET /rest/api/3/settings/columns`
- `set(_:)`: `PUT /rest/api/3/settings/columns`

### `AtlassianJiraContracts4.Status`

- `list()`: `GET /rest/api/3/status`
- `get(idOrName:)`: `GET /rest/api/3/status/{idOrName}`

### `AtlassianJiraContracts4.Statuscategory`

- `list()`: `GET /rest/api/3/statuscategory`
- `get(idOrKey:)`: `GET /rest/api/3/statuscategory/{idOrKey}`

### `AtlassianJiraContracts4.Statuses`

- `list(_:)`: `GET /rest/api/3/statuses`
- `create(_:)`: `POST /rest/api/3/statuses`
- `update(_:)`: `PUT /rest/api/3/statuses`
- `delete(_:)`: `DELETE /rest/api/3/statuses`

### `AtlassianJiraContracts4.Statuses.ByNames`

- `list(_:)`: `GET /rest/api/3/statuses/byNames`

### `AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages`

- `get(statusId:projectId:_:)`: `GET /rest/api/3/statuses/{statusId}/project/{projectId}/issueTypeUsages`

### `AtlassianJiraContracts4.Statuses.ProjectUsages`

- `get(statusId:_:)`: `GET /rest/api/3/statuses/{statusId}/projectUsages`

### `AtlassianJiraContracts4.Statuses.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/statuses/search`

### `AtlassianJiraContracts4.Statuses.WorkflowUsages`

- `get(statusId:_:)`: `GET /rest/api/3/statuses/{statusId}/workflowUsages`

### `AtlassianJiraContracts4.Task`

- `get(taskId:)`: `GET /rest/api/3/task/{taskId}`
- `cancel(taskId:)`: `POST /rest/api/3/task/{taskId}/cancel`

### `AtlassianJiraContracts4.UiModifications`

- `list(_:)`: `GET /rest/api/3/uiModifications`
- `create(_:)`: `POST /rest/api/3/uiModifications`
- `update(uiModificationId:_:)`: `PUT /rest/api/3/uiModifications/{uiModificationId}`
- `delete(uiModificationId:)`: `DELETE /rest/api/3/uiModifications/{uiModificationId}`

### `AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner`

- `get(type:entityId:)`: `GET /rest/api/3/universal_avatar/type/{type}/owner/{entityId}`
- `create(type:entityId:_:_:)`: `POST /rest/api/3/universal_avatar/type/{type}/owner/{entityId}`

### `AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Avatar`

- `delete(type:entityId:id:)`: `DELETE /rest/api/3/universal_avatar/type/{type}/owner/{entityId}/avatar/{id}`

### `AtlassianJiraContracts4.UniversalAvatar.View.TypeValue`

- `get(type:_:)`: `GET /rest/api/3/universal_avatar/view/type/{type}`

### `AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar`

- `get(type:id:_:)`: `GET /rest/api/3/universal_avatar/view/type/{type}/avatar/{id}`

### `AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner`

- `get(type:entityId:_:)`: `GET /rest/api/3/universal_avatar/view/type/{type}/owner/{entityId}`

### `AtlassianJiraContracts4.User`

- `get(_:)`: `GET /rest/api/3/user`
- `create(_:)`: `POST /rest/api/3/user`
- `delete(_:)`: `DELETE /rest/api/3/user`

### `AtlassianJiraContracts4.User.Assignable.MultiProjectSearch`

- `list(_:)`: `GET /rest/api/3/user/assignable/multiProjectSearch`

### `AtlassianJiraContracts4.User.Assignable.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/user/assignable/search`

### `AtlassianJiraContracts4.User.Bulk`

- `list(_:)`: `GET /rest/api/3/user/bulk`

### `AtlassianJiraContracts4.User.Bulk.Migration`

- `list(_:)`: `GET /rest/api/3/user/bulk/migration`

### `AtlassianJiraContracts4.User.Columns`

- `list(_:)`: `GET /rest/api/3/user/columns`
- `set(_:_:)`: `PUT /rest/api/3/user/columns`
- `delete(_:)`: `DELETE /rest/api/3/user/columns`

### `AtlassianJiraContracts4.User.Email`

- `get(_:)`: `GET /rest/api/3/user/email`

### `AtlassianJiraContracts4.User.Email.Bulk`

- `get(_:)`: `GET /rest/api/3/user/email/bulk`

### `AtlassianJiraContracts4.User.Groups`

- `list(_:)`: `GET /rest/api/3/user/groups`

### `AtlassianJiraContracts4.User.Permission.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/user/permission/search`

### `AtlassianJiraContracts4.User.Picker`

- `callAsFunction(_:)`: `GET /rest/api/3/user/picker`

### `AtlassianJiraContracts4.User.Properties`

- `list(_:)`: `GET /rest/api/3/user/properties`
- `get(propertyKey:_:)`: `GET /rest/api/3/user/properties/{propertyKey}`
- `set(propertyKey:_:_:)`: `PUT /rest/api/3/user/properties/{propertyKey}`
- `delete(propertyKey:_:)`: `DELETE /rest/api/3/user/properties/{propertyKey}`

### `AtlassianJiraContracts4.User.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/user/search`

### `AtlassianJiraContracts4.User.Search.Query`

- `list(_:)`: `GET /rest/api/3/user/search/query`

### `AtlassianJiraContracts4.User.Search.Query.Key`

- `list(_:)`: `GET /rest/api/3/user/search/query/key`

### `AtlassianJiraContracts4.User.Viewissue.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/user/viewissue/search`

### `AtlassianJiraContracts4.Users`

- `list(_:)`: `GET /rest/api/3/users`

### `AtlassianJiraContracts4.Users.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/users/search`

### `AtlassianJiraContracts4.Version`

- `create(_:)`: `POST /rest/api/3/version`
- `get(versionId:_:)`: `GET /rest/api/3/version/{versionId}`
- `update(versionId:_:)`: `PUT /rest/api/3/version/{versionId}`
- `delete(versionId:_:)`: `DELETE /rest/api/3/version/{versionId}`
- `move(versionId:_:)`: `POST /rest/api/3/version/{versionId}/move`
- `removeAndSwap(versionId:_:)`: `POST /rest/api/3/version/{versionId}/removeAndSwap`

### `AtlassianJiraContracts4.Version.Mergeto`

- `merge(versionId:moveIssuesTo:)`: `PUT /rest/api/3/version/{versionId}/mergeto/{moveIssuesTo}`

### `AtlassianJiraContracts4.Version.RelatedIssueCounts`

- `get(versionId:)`: `GET /rest/api/3/version/{versionId}/relatedIssueCounts`

### `AtlassianJiraContracts4.Version.Relatedwork`

- `delete(versionId:relatedWorkId:)`: `DELETE /rest/api/3/version/{versionId}/relatedwork/{relatedWorkId}`
- `list(versionId:)`: `GET /rest/api/3/version/{versionId}/relatedwork`
- `create(versionId:_:)`: `POST /rest/api/3/version/{versionId}/relatedwork`
- `update(versionId:_:)`: `PUT /rest/api/3/version/{versionId}/relatedwork`

### `AtlassianJiraContracts4.Version.UnresolvedIssueCount`

- `get(versionId:)`: `GET /rest/api/3/version/{versionId}/unresolvedIssueCount`

### `AtlassianJiraContracts4.Webhook`

- `list(_:)`: `GET /rest/api/3/webhook`
- `create(_:)`: `POST /rest/api/3/webhook`
- `delete(_:)`: `DELETE /rest/api/3/webhook`

### `AtlassianJiraContracts4.Webhook.Failed`

- `list(_:)`: `GET /rest/api/3/webhook/failed`

### `AtlassianJiraContracts4.Webhook.Refresh`

- `callAsFunction(_:)`: `PUT /rest/api/3/webhook/refresh`

### `AtlassianJiraContracts4.Workflow`

- `delete(workflowId:)`: `DELETE /rest/api/3/workflow/{workflowId}`

### `AtlassianJiraContracts4.Workflow.History`

- `read(_:)`: `POST /rest/api/3/workflow/history`

### `AtlassianJiraContracts4.Workflow.History.List`

- `callAsFunction(_:_:)`: `POST /rest/api/3/workflow/history/list`

### `AtlassianJiraContracts4.Workflow.Project.IssueTypeUsages`

- `get(workflowId:projectId:_:)`: `GET /rest/api/3/workflow/{workflowId}/project/{projectId}/issueTypeUsages`

### `AtlassianJiraContracts4.Workflow.ProjectUsages`

- `get(workflowId:_:)`: `GET /rest/api/3/workflow/{workflowId}/projectUsages`

### `AtlassianJiraContracts4.Workflow.Rule.Config`

- `list(_:)`: `GET /rest/api/3/workflow/rule/config`
- `update(_:)`: `PUT /rest/api/3/workflow/rule/config`

### `AtlassianJiraContracts4.Workflow.Rule.Config.Delete`

- `callAsFunction(_:)`: `PUT /rest/api/3/workflow/rule/config/delete`

### `AtlassianJiraContracts4.Workflow.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/workflow/search`

### `AtlassianJiraContracts4.Workflow.WorkflowSchemes`

- `get(workflowId:_:)`: `GET /rest/api/3/workflow/{workflowId}/workflowSchemes`

### `AtlassianJiraContracts4.Workflows`

- `read(_:)`: `POST /rest/api/3/workflows`

### `AtlassianJiraContracts4.Workflows.Capabilities`

- `get(_:)`: `GET /rest/api/3/workflows/capabilities`

### `AtlassianJiraContracts4.Workflows.Copy`

- `callAsFunction(_:)`: `POST /rest/api/3/workflows/copy`

### `AtlassianJiraContracts4.Workflows.Create`

- `callAsFunction(_:)`: `POST /rest/api/3/workflows/create`

### `AtlassianJiraContracts4.Workflows.Create.Validation`

- `callAsFunction(_:)`: `POST /rest/api/3/workflows/create/validation`

### `AtlassianJiraContracts4.Workflows.DefaultEditor`

- `get()`: `GET /rest/api/3/workflows/defaultEditor`

### `AtlassianJiraContracts4.Workflows.Preview`

- `callAsFunction(_:)`: `POST /rest/api/3/workflows/preview`

### `AtlassianJiraContracts4.Workflows.Search`

- `callAsFunction(_:)`: `GET /rest/api/3/workflows/search`

### `AtlassianJiraContracts4.Workflows.Update`

- `callAsFunction(_:)`: `POST /rest/api/3/workflows/update`

### `AtlassianJiraContracts4.Workflows.Update.Validation`

- `callAsFunction(_:)`: `POST /rest/api/3/workflows/update/validation`

### `AtlassianJiraContracts4.Workflowscheme`

- `list(_:)`: `GET /rest/api/3/workflowscheme`
- `create(_:)`: `POST /rest/api/3/workflowscheme`
- `get(workflowSchemeId:_:)`: `GET /rest/api/3/workflowscheme/{workflowSchemeId}`
- `replace(workflowSchemeId:_:)`: `PUT /rest/api/3/workflowscheme/{workflowSchemeId}`
- `delete(workflowSchemeId:)`: `DELETE /rest/api/3/workflowscheme/{workflowSchemeId}`
- `createDraft(workflowSchemeId:)`: `POST /rest/api/3/workflowscheme/{workflowSchemeId}/createdraft`

### `AtlassianJiraContracts4.Workflowscheme.Default`

- `get(workflowSchemeId:_:)`: `GET /rest/api/3/workflowscheme/{workflowSchemeId}/default`
- `update(workflowSchemeId:_:)`: `PUT /rest/api/3/workflowscheme/{workflowSchemeId}/default`
- `delete(workflowSchemeId:_:)`: `DELETE /rest/api/3/workflowscheme/{workflowSchemeId}/default`

### `AtlassianJiraContracts4.Workflowscheme.Draft`

- `get(workflowSchemeId:)`: `GET /rest/api/3/workflowscheme/{workflowSchemeId}/draft`
- `update(workflowSchemeId:_:)`: `PUT /rest/api/3/workflowscheme/{workflowSchemeId}/draft`
- `delete(workflowSchemeId:)`: `DELETE /rest/api/3/workflowscheme/{workflowSchemeId}/draft`

### `AtlassianJiraContracts4.Workflowscheme.Draft.Default`

- `get(workflowSchemeId:)`: `GET /rest/api/3/workflowscheme/{workflowSchemeId}/draft/default`
- `update(workflowSchemeId:_:)`: `PUT /rest/api/3/workflowscheme/{workflowSchemeId}/draft/default`
- `delete(workflowSchemeId:)`: `DELETE /rest/api/3/workflowscheme/{workflowSchemeId}/draft/default`

### `AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype`

- `get(workflowSchemeId:issueType:)`: `GET /rest/api/3/workflowscheme/{workflowSchemeId}/draft/issuetype/{issueType}`
- `set(workflowSchemeId:issueType:_:)`: `PUT /rest/api/3/workflowscheme/{workflowSchemeId}/draft/issuetype/{issueType}`
- `delete(workflowSchemeId:issueType:)`: `DELETE /rest/api/3/workflowscheme/{workflowSchemeId}/draft/issuetype/{issueType}`

### `AtlassianJiraContracts4.Workflowscheme.Draft.Publish`

- `callAsFunction(workflowSchemeId:_:_:)`: `POST /rest/api/3/workflowscheme/{workflowSchemeId}/draft/publish`

### `AtlassianJiraContracts4.Workflowscheme.Draft.Workflow`

- `get(workflowSchemeId:_:)`: `GET /rest/api/3/workflowscheme/{workflowSchemeId}/draft/workflow`
- `update(workflowSchemeId:_:_:)`: `PUT /rest/api/3/workflowscheme/{workflowSchemeId}/draft/workflow`
- `delete(workflowSchemeId:_:)`: `DELETE /rest/api/3/workflowscheme/{workflowSchemeId}/draft/workflow`

### `AtlassianJiraContracts4.Workflowscheme.Issuetype`

- `get(workflowSchemeId:issueType:_:)`: `GET /rest/api/3/workflowscheme/{workflowSchemeId}/issuetype/{issueType}`
- `set(workflowSchemeId:issueType:_:)`: `PUT /rest/api/3/workflowscheme/{workflowSchemeId}/issuetype/{issueType}`
- `delete(workflowSchemeId:issueType:_:)`: `DELETE /rest/api/3/workflowscheme/{workflowSchemeId}/issuetype/{issueType}`

### `AtlassianJiraContracts4.Workflowscheme.Project`

- `list(_:)`: `GET /rest/api/3/workflowscheme/project`
- `set(_:)`: `PUT /rest/api/3/workflowscheme/project`

### `AtlassianJiraContracts4.Workflowscheme.Project.Switch`

- `callAsFunction(_:)`: `POST /rest/api/3/workflowscheme/project/switch`

### `AtlassianJiraContracts4.Workflowscheme.ProjectUsages`

- `get(workflowSchemeId:_:)`: `GET /rest/api/3/workflowscheme/{workflowSchemeId}/projectUsages`

### `AtlassianJiraContracts4.Workflowscheme.Read`

- `callAsFunction(_:)`: `POST /rest/api/3/workflowscheme/read`

### `AtlassianJiraContracts4.Workflowscheme.Update`

- `callAsFunction(_:)`: `POST /rest/api/3/workflowscheme/update`

### `AtlassianJiraContracts4.Workflowscheme.Update.Mappings`

- `callAsFunction(_:)`: `POST /rest/api/3/workflowscheme/update/mappings`

### `AtlassianJiraContracts4.Workflowscheme.Workflow`

- `get(workflowSchemeId:_:)`: `GET /rest/api/3/workflowscheme/{workflowSchemeId}/workflow`
- `update(workflowSchemeId:_:_:)`: `PUT /rest/api/3/workflowscheme/{workflowSchemeId}/workflow`
- `delete(workflowSchemeId:_:)`: `DELETE /rest/api/3/workflowscheme/{workflowSchemeId}/workflow`

### `AtlassianJiraContracts4.Worklog.Deleted`

- `list(_:)`: `GET /rest/api/3/worklog/deleted`

### `AtlassianJiraContracts4.Worklog.List`

- `callAsFunction(_:_:)`: `POST /rest/api/3/worklog/list`

### `AtlassianJiraContracts4.Worklog.Updated`

- `list(_:)`: `GET /rest/api/3/worklog/updated`

## Laws

- `Atlassian.Jira.API.Laws.reads(_:)`

## Left out

- Signing in: `Atlassian.Jira.client(at:email:token:over:)` takes an API token and the address of its account, and `client(at:token:over:)` an access token of OAuth 2.0. A call goes to `.site("example")`, `https://example.atlassian.net`, or through Atlassian's gateway to `.cloud(id:)`, which OAuth 2.0 needs. Getting and renewing an access token, and the signed tokens of Connect apps, are left to the caller.
- Jira Software (boards, sprints, backlogs) and Jira Service Management, which Atlassian describes in files of their own.
- The Atlassian Document Format: a description, a comment's body and other rich text are `JSON`.
- The fields of an issue as types: each site has its own, so `fields` holds `JSON` by the field's key.
- Times that Jira writes without a colon in the zone, such as `2021-01-17T12:34:00.000+0000`, are not RFC 3339: `text` holds them as they were sent.

## Notice

`Tests/Fixtures/swagger-v3.v3.json` is Atlassian's own description of the Jira Cloud platform REST API, version 3, 632 operations, fetched unchanged on 30 December 2026 from [developer.atlassian.com](https://developer.atlassian.com/cloud/jira/platform/swagger-v3.v3.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Atlassian, which neither makes nor endorses it. Jira and Atlassian are trademarks of Atlassian.

The generated code follows the corrections in `Tests/Fixtures/profile.json`, which `Tests/Fixtures/NOTICE.md` lists with their reasons.
