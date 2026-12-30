import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.App.Field {
    public struct Value: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.App.Field {
    public var value: Atlassian.Jira.Path.App.Field.Value { .init(contract: contract) }
}

extension Atlassian.Jira.Path.App.Field.Value {
    public func update(generateChangelog: Bool? = nil, generateAppEvents: Bool? = nil, updates: [Atlassian.Jira.MultipleCustomFieldValuesUpdate]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.app.field.value.update(
            AtlassianJiraContracts1.App.Field.Value.Request.UpdateQuery2(generateChangelog: generateChangelog, generateAppEvents: generateAppEvents),
            AtlassianJiraContracts1.App.Field.Value.Request.UpdateQuery(updates: updates)
        )
    }
}
