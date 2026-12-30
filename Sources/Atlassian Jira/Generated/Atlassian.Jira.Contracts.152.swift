public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.PriorityschemeStep {
    public struct Projects: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: String
    }
}

extension Atlassian.Jira.Path.PriorityschemeStep {
    public var projects: Atlassian.Jira.Path.PriorityschemeStep.Projects { .init(contract: contract, schemeId: schemeId) }
}

extension Atlassian.Jira.Path.PriorityschemeStep.Projects {
    public func list(startAt: String? = nil, maxResults: String? = nil, projectId: [Int64]? = nil, query: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectPage {
        try await self.contract.priorityscheme.projects.list(
            schemeId: self.schemeId,
            AtlassianJiraContracts3.Priorityscheme.Projects.Request.ListQuery(startAt: startAt, maxResults: maxResults, projectId: projectId, query: query)
        )
    }
}
