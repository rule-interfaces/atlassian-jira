import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Workflows: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var workflows: Atlassian.Jira.Path.Workflows { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows {
    public func read(
        projectAndIssueTypes: [Atlassian.Jira.ProjectAndIssueTypePair]? = nil,
        workflowIds: [String]? = nil,
        workflowNames: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowReadResponse {
        try await self.contract.workflows.read(AtlassianJiraContracts4.Workflows.Request.Read(projectAndIssueTypes: projectAndIssueTypes, workflowIds: workflowIds, workflowNames: workflowNames))
    }
}
