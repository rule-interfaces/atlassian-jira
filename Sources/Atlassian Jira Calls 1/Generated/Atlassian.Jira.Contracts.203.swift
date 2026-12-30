import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Projects {
    public struct Fields: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Projects {
    public var fields: Atlassian.Jira.Path.Projects.Fields { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Projects.Fields {
    public func list(
        projectId: [Int64],
        workTypeId: [Int64],
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        fieldId: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectFieldPage {
        try await self.contract.projects.fields.list(
            AtlassianJiraContracts3.Projects.Fields.Request.ListQuery(projectId: projectId, workTypeId: workTypeId, startAt: startAt, maxResults: maxResults, fieldId: fieldId)
        )
    }
}
