import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.App.FieldStep {
    public struct Value: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldIdOrKey: String
    }
}

extension Atlassian.Jira.Path.App.FieldStep {
    public var value: Atlassian.Jira.Path.App.FieldStep.Value { .init(contract: contract, fieldIdOrKey: fieldIdOrKey) }
}

extension Atlassian.Jira.Path.App.FieldStep.Value {
    public func update(generateChangelog: Bool? = nil, generateAppEvents: Bool? = nil, updates: [Atlassian.Jira.CustomFieldValueUpdate]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.app.field.value.update(
            fieldIdOrKey: self.fieldIdOrKey,
            AtlassianJiraContracts1.App.Field.Value.Request.UpdateFieldIdOrKeyQuery(generateChangelog: generateChangelog, generateAppEvents: generateAppEvents),
            AtlassianJiraContracts1.App.Field.Value.Request.UpdateFieldIdOrKey(updates: updates)
        )
    }
}
