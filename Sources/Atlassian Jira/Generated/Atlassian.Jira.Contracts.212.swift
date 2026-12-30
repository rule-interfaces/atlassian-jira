public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.WorkflowStep {
    public struct WorkflowSchemes: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowId: String
    }
}

extension Atlassian.Jira.Path.WorkflowStep {
    public var workflowSchemes: Atlassian.Jira.Path.WorkflowStep.WorkflowSchemes { .init(contract: contract, workflowId: workflowId) }
}

extension Atlassian.Jira.Path.WorkflowStep.WorkflowSchemes {
    public func get(nextPageToken: String? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowSchemeUsageDTO {
        try await self.contract.workflow.workflowSchemes.get(
            workflowId: self.workflowId,
            AtlassianJiraContracts4.Workflow.WorkflowSchemes.Request.GetQuery(nextPageToken: nextPageToken, maxResults: maxResults)
        )
    }
}
