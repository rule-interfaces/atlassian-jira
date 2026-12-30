public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.StatusesStep {
    public struct WorkflowUsages: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let statusId: String
    }
}

extension Atlassian.Jira.Path.StatusesStep {
    public var workflowUsages: Atlassian.Jira.Path.StatusesStep.WorkflowUsages { .init(contract: contract, statusId: statusId) }
}

extension Atlassian.Jira.Path.StatusesStep.WorkflowUsages {
    public func get(nextPageToken: String? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StatusWorkflowUsage {
        try await self.contract.statuses.workflowUsages.get(
            statusId: self.statusId,
            AtlassianJiraContracts4.Statuses.WorkflowUsages.Request.GetQuery(nextPageToken: nextPageToken, maxResults: maxResults)
        )
    }
}
