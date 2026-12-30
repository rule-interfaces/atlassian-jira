public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.WorkflowStep {
    public struct ProjectUsages: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowId: String
    }
}

extension Atlassian.Jira.Path.WorkflowStep {
    public var projectUsages: Atlassian.Jira.Path.WorkflowStep.ProjectUsages { .init(contract: contract, workflowId: workflowId) }
}

extension Atlassian.Jira.Path.WorkflowStep.ProjectUsages {
    public func get(nextPageToken: String? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowProjectUsage {
        try await self.contract.workflow.projectUsages.get(
            workflowId: self.workflowId,
            AtlassianJiraContracts4.Workflow.ProjectUsages.Request.GetQuery(nextPageToken: nextPageToken, maxResults: maxResults)
        )
    }
}
