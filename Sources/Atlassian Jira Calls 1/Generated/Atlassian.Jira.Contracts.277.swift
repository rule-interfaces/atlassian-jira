import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflow.History {
    public struct List: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflow.History {
    public var list: Atlassian.Jira.Path.Workflow.History.List { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflow.History.List {
    public func callAsFunction(expand: String? = nil, workflowId: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowHistoryListResponse {
        try await self.contract.workflow.history.list(
            AtlassianJiraContracts4.Workflow.History.List.RequestValues.CallAsFunctionQuery(expand: expand),
            AtlassianJiraContracts4.Workflow.History.List.RequestValues.CallAsFunction(workflowId: workflowId)
        )
    }
}
