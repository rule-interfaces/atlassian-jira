public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.StatusesStep.ProjectStep {
    public struct IssueTypeUsages: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let statusId: String
        package let projectId: String
    }
}

extension Atlassian.Jira.Path.StatusesStep.ProjectStep {
    public var issueTypeUsages: Atlassian.Jira.Path.StatusesStep.ProjectStep.IssueTypeUsages { .init(contract: contract, statusId: statusId, projectId: projectId) }
}

extension Atlassian.Jira.Path.StatusesStep.ProjectStep.IssueTypeUsages {
    public func get(nextPageToken: String? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StatusProjectIssueTypeUsageDTO {
        try await self.contract.statuses.project.issueTypeUsages.get(
            statusId: self.statusId,
            projectId: self.projectId,
            AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages.Request.GetQuery(nextPageToken: nextPageToken, maxResults: maxResults)
        )
    }
}
