public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.WorkflowStep.ProjectStep {
    public struct IssueTypeUsages: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowId: String
        package let projectId: Int64
    }
}

extension Atlassian.Jira.Path.WorkflowStep.ProjectStep {
    public var issueTypeUsages: Atlassian.Jira.Path.WorkflowStep.ProjectStep.IssueTypeUsages { .init(contract: contract, workflowId: workflowId, projectId: projectId) }
}

extension Atlassian.Jira.Path.WorkflowStep.ProjectStep.IssueTypeUsages {
    public func get(nextPageToken: String? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowProjectIssueTypeUsageDTO {
        try await self.contract.workflow.project.issueTypeUsages.get(
            workflowId: self.workflowId,
            projectId: self.projectId,
            AtlassianJiraContracts4.Workflow.Project.IssueTypeUsages.Request.GetQuery(nextPageToken: nextPageToken, maxResults: maxResults)
        )
    }
}
