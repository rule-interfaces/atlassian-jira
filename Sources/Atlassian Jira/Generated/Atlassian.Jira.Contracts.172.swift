public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Permissionscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var permissionscheme: Atlassian.Jira.Path.ProjectStep.Permissionscheme { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Permissionscheme {
    public func get(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme {
        try await self.contract.project.permissionscheme.get(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Project.Permissionscheme.Request.GetQuery(expand: expand))
    }

    public func set(id: Int64, expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme {
        try await self.contract.project.permissionscheme.set(
            projectIdOrKey: self.projectIdOrKey,
            AtlassianJiraContracts3.Project.Permissionscheme.Request.SetQuery(expand: expand),
            AtlassianJiraContracts3.Project.Permissionscheme.Request.Set(id: id)
        )
    }
}
