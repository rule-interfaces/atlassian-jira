import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path {
    public struct Group: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var group: Atlassian.Jira.Path.Group { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Group {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(groupname: String? = nil, groupId: String? = nil, expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Group {
        try await self.contract.group.get(AtlassianJiraContracts2.Group.Request.GetQuery(groupname: groupname, groupId: groupId, expand: expand))
    }

    public func create(name: String, additional: [String: JSON] = [:]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Group {
        try await self.contract.group.create(AtlassianJiraContracts2.Group.Request.Create(name: name, additional: additional))
    }

    public func delete(groupname: String? = nil, groupId: String? = nil, swapGroup: String? = nil, swapGroupId: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.group.delete(AtlassianJiraContracts2.Group.Request.DeleteQuery(groupname: groupname, groupId: groupId, swapGroup: swapGroup, swapGroupId: swapGroupId))
    }
}
