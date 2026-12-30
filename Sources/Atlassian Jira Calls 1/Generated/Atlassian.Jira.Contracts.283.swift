import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflows {
    public struct Capabilities: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflows {
    public var capabilities: Atlassian.Jira.Path.Workflows.Capabilities { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows.Capabilities {
    public func get(workflowId: String? = nil, projectId: String? = nil, issueTypeId: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowCapabilities {
        try await self.contract.workflows.capabilities.get(AtlassianJiraContracts4.Workflows.Capabilities.Request.GetQuery(workflowId: workflowId, projectId: projectId, issueTypeId: issueTypeId))
    }
}
