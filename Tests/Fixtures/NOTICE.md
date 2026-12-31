# Notice

`swagger-v3.v3.json` is Atlassian's description of the Jira Cloud platform REST API. It is not part of the work of rule.codes.

- Address: https://developer.atlassian.com/cloud/jira/platform/swagger-v3.v3.json
- Fetched: 30 December 2026
- SHA-256: `b78fbb2d363a607bfcdce87add762fd011a3f779370c7660cc8c84cd7aa85c60`
- `info.version`: `1001.0.0-SNAPSHOT-3cc65813f68b3babcf3710fb6b80844f6193af74`
- Form: OpenAPI 3.0.1, 632 operations
- Licence: the file itself states Apache 2.0 in `info.license`, with the address http://www.apache.org/licenses/LICENSE-2.0.html. The standard text of that licence stands beside it in `LICENSE`.

Nothing in the file was changed: it is byte for byte as fetched.

This repository is independent of Atlassian and not affiliated with it. Jira and Atlassian are trademarks of Atlassian.

Since then the weekly update (`.github/workflows/update.yml`) copies the files again, from the addresses in `source.json`, so the date, checksum, version and count of operations above are those of the first copy, and the history of each file says when its present copy was made.

## Corrections

The generator reads the description with the corrections of `profile.json`. The file above stays as it is. Unless
another source is named, each follows the description's own words on the operation.

| Correction | Why |
|---|---|
| one name for one path parameter: `issueTypeId` for `id` below `/issuetype`, `projectIdOrKey` for `projectId` and `projectKeyOrId` below `/project`, and so for dashboards, fields, worklogs, issue security schemes, notification schemes, avatars' owners, versions, workflows and workflow schemes | the description names one place in several ways, which would give it several steps in the chain of calls |
| a success whose schema is `{}`, without an example, has no body | the description says nothing of a body there: these set a property or do an action, and most answer 204 |
| `PUT /issue/{issueIdOrKey}` with status 200 gives the issue | `returnIssue`: the reply has the format of the call that gets an issue |
| an attachment's content and thumbnail are bytes with a `Content-Type`; status 303 gives `Location` | the description states no content for them |
| an avatar's image is bytes with a `Content-Type` | the description lists `image/png`, `image/svg+xml` and any type without a schema, and JSON for a stream |
| an avatar is sent as bytes of an `image` type the caller names | "Content-Type: image/image type" |
| attachments are sent as the parts `file` of a form | "the name of the multipart/form-data parameter that contains the attachments must be `file`" |
| the columns of the navigator and of a user are sent as form fields, those of a filter as JSON | "expressed as HTML form data", and "send the columns as a JSON request body" |
| plans and their teams are changed with a list of JSON Patch operations | RFC 6902, which the operation names; its example is such a list |
| updating a workflow scheme and publishing its draft may answer 303 with a task | the description lists it beside the success |
| a mandatory field of a bulk move is told by its `type`, `raw` or `adf` | the two schemas: the mapping of the description names values `type` cannot have |
| a context variable of a Jira expression is one of its three kinds | the description states the choice and an object beside it |
| a gadget's position has `column` and `row` | the description names the two properties by their own sentences; its examples say `column` and `row` |
| a PCRI, which names an entity of a new project, is text | the description's format `pcri:[entityType]:[type]:[entityId]` and its examples |
| the custom variables of a Jira expression are an object of variables, or lists of them, by name | "you can then access them from the Jira expression by key", and the example |
| a `JsonNode` is any JSON | the description lists the members of a Java class; the examples hold other JSON |
| the times of an attachment, a bulk operation, a change, an export, a project's insight and a webhook's end are a date-time or a number | the examples hold the one where the description states the other, or both |
| not required: the context of a contextual configuration, the key of a workflow rule, whether an option of a context is disabled, the operations and schema of a field's metadata | the examples lack them |
| a context's id may be null in the contexts of projects and issue types | the example |
| not required: `targetToMultipleSourceMapping`, `securitySchemeLevelMembers`; `issueIdOrKeys` is `issueIdsOrKeys` | the description requires properties it does not state |

`x-lists` is no correction: it names the calls that give a list `list`. The names under `types`, `steps` and `operations`
are this package's own.

The shape of a refusal follows the schema `ErrorCollection`; `message` is read too.
