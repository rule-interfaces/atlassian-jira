import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Config.FieldschemesStep {
    public struct Projects: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.Config.FieldschemesStep {
    public var projects: Atlassian.Jira.Path.Config.FieldschemesStep.Projects { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.Config.FieldschemesStep.Projects {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        projectId: [Int64]? = nil,
        query: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldAssociationSchemeProjectSearchResultPage {
        try await self.contract.config.fieldschemes.projects.list(
            id: self.id,
            AtlassianJiraContracts1.Config.Fieldschemes.Projects.Request.ListIdQuery(startAt: startAt, maxResults: maxResults, projectId: projectId, query: query)
        )
    }
}
