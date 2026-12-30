import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Config {
    public struct Fieldschemes: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Config {
    public var fieldschemes: Atlassian.Jira.Path.Config.Fieldschemes { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Config.Fieldschemes {
    public func list(
        projectId: [Int64]? = nil,
        query: String? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetFieldAssociationSchemeResponsePage {
        try await self.contract.config.fieldschemes.list(AtlassianJiraContracts1.Config.Fieldschemes.Request.ListQuery(projectId: projectId, query: query, startAt: startAt, maxResults: maxResults))
    }

    public func create(name: String, description: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreateFieldAssociationSchemeResponse {
        try await self.contract.config.fieldschemes.create(AtlassianJiraContracts1.Config.Fieldschemes.Request.Create(name: name, description: description))
    }
}
