import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Fieldconfiguration: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var fieldconfiguration: Atlassian.Jira.Path.Fieldconfiguration { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Fieldconfiguration {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        id: [Int64]? = nil,
        isDefault: Bool? = nil,
        query: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationDetailsPage {
        try await self.contract.fieldconfiguration.list(
            AtlassianJiraContracts1.Fieldconfiguration.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id, isDefault: isDefault, query: query)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(name: String, description: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfiguration {
        try await self.contract.fieldconfiguration.create(AtlassianJiraContracts1.Fieldconfiguration.Request.Create(name: name, description: description))
    }
}
