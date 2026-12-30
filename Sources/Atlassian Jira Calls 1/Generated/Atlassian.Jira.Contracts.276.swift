import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflow {
    public struct History: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflow {
    public var history: Atlassian.Jira.Path.Workflow.History { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflow.History {
    public func read(version: Int64? = nil, workflowId: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowHistoryReadResponse {
        try await self.contract.workflow.history.read(AtlassianJiraContracts4.Workflow.History.Request.Read(version: version, workflowId: workflowId))
    }
}
