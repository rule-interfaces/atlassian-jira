public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.RoleStep {
    public struct Actors: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.RoleStep {
    public var actors: Atlassian.Jira.Path.RoleStep.Actors { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.RoleStep.Actors {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole { try await self.contract.role.actors.get(id: self.id) }

    public func add(group: [String]? = nil, groupId: [String]? = nil, user: [String]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole {
        try await self.contract.role.actors.add(id: self.id, AtlassianJiraContracts3.Role.Actors.Request.Add(group: group, groupId: groupId, user: user))
    }

    public func delete(user: String? = nil, groupId: String? = nil, group: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole {
        try await self.contract.role.actors.delete(id: self.id, AtlassianJiraContracts3.Role.Actors.Request.DeleteQuery(user: user, groupId: groupId, group: group))
    }
}
