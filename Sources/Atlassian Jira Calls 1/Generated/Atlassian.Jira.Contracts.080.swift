import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Fieldconfigurationscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var fieldconfigurationscheme: Atlassian.Jira.Path.Fieldconfigurationscheme { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Fieldconfigurationscheme {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, id: [Int64]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationSchemePage {
        try await self.contract.fieldconfigurationscheme.list(AtlassianJiraContracts1.Fieldconfigurationscheme.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(name: String, description: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationScheme {
        try await self.contract.fieldconfigurationscheme.create(AtlassianJiraContracts1.Fieldconfigurationscheme.Request.Create(name: name, description: description))
    }
}
