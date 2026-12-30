import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflows {
    public struct Preview: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflows {
    public var preview: Atlassian.Jira.Path.Workflows.Preview { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows.Preview {
    public func callAsFunction(
        projectId: String,
        issueTypeIds: [String]? = nil,
        workflowIds: [String]? = nil,
        workflowNames: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowPreviewResponse {
        try await self.contract.workflows.preview(
            AtlassianJiraContracts4.Workflows.Preview.RequestValues.CallAsFunction(projectId: projectId, issueTypeIds: issueTypeIds, workflowIds: workflowIds, workflowNames: workflowNames)
        )
    }
}
