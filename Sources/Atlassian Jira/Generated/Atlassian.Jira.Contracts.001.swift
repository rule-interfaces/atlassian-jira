public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflowscheme {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflowscheme {
    public var project: Atlassian.Jira.Path.Workflowscheme.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflowscheme.Project {
    public func list(projectId: [Int64]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContainerOfWorkflowSchemeAssociations {
        try await self.contract.workflowscheme.project.list(AtlassianJiraContracts4.Workflowscheme.Project.Request.ListQuery(projectId: projectId))
    }

    public func set(projectId: String, workflowSchemeId: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.workflowscheme.project.set(AtlassianJiraContracts4.Workflowscheme.Project.Request.Set(projectId: projectId, workflowSchemeId: workflowSchemeId))
    }
}
