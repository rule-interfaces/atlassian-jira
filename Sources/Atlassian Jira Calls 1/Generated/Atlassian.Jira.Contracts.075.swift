public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Field: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var field: Atlassian.Jira.Path.Field { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Field {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.FieldDetails] { try await self.contract.field.list() }

    public func create(
        name: String,
        type: String,
        description: String? = nil,
        searcherKey: AtlassianJiraContracts1.Field.Request.Create.SearcherKey? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldDetails {
        try await self.contract.field.create(AtlassianJiraContracts1.Field.Request.Create(name: name, type: type, description: description, searcherKey: searcherKey))
    }
}
