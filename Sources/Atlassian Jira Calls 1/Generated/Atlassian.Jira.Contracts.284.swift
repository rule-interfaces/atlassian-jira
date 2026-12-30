import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflows {
    public struct Copy: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflows {
    public var copy: Atlassian.Jira.Path.Workflows.Copy { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows.Copy {
    public func callAsFunction(workflowId: String, workflowName: String, description: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowCreateResponse {
        try await self.contract.workflows.copy(AtlassianJiraContracts4.Workflows.Copy.RequestValues.CallAsFunction(workflowId: workflowId, workflowName: workflowName, description: description))
    }
}
