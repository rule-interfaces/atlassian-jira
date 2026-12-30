public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct RoleStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public func role(_ id: Int64) -> Atlassian.Jira.Path.ProjectStep.RoleStep { .init(contract: contract, projectIdOrKey: projectIdOrKey, id: id) }
}

extension Atlassian.Jira.Path.ProjectStep.RoleStep {
    public func get(excludeInactiveUsers: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole {
        try await self.contract.project.role.get(
            projectIdOrKey: self.projectIdOrKey,
            id: self.id,
            AtlassianJiraContracts3.Project.Role.Request.GetProjectIdOrKeyIdQuery(excludeInactiveUsers: excludeInactiveUsers)
        )
    }

    public func add(group: [String]? = nil, groupId: [String]? = nil, user: [String]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole {
        try await self.contract.project.role.add(projectIdOrKey: self.projectIdOrKey, id: self.id, AtlassianJiraContracts3.Project.Role.Request.Add(group: group, groupId: groupId, user: user))
    }

    public func set(categorisedActors: [String: [String]]? = nil, id: Int64? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole {
        try await self.contract.project.role.set(projectIdOrKey: self.projectIdOrKey, id: self.id, AtlassianJiraContracts3.Project.Role.Request.Set(categorisedActors: categorisedActors, id: id))
    }

    public func delete(user: String? = nil, group: String? = nil, groupId: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.project.role.delete(
            projectIdOrKey: self.projectIdOrKey,
            id: self.id,
            AtlassianJiraContracts3.Project.Role.Request.DeleteQuery(user: user, group: group, groupId: groupId)
        )
    }
}
