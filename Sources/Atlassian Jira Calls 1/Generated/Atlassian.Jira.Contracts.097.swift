import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path.Group {
    public struct User: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Group {
    public var user: Atlassian.Jira.Path.Group.User { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Group.User {
    public func add(
        groupname: String? = nil,
        groupId: String? = nil,
        accountId: String? = nil,
        name: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Group {
        try await self.contract.group.user.add(
            AtlassianJiraContracts2.Group.User.Request.AddQuery(groupname: groupname, groupId: groupId),
            AtlassianJiraContracts2.Group.User.Request.Add(accountId: accountId, name: name, additional: additional)
        )
    }

    public func delete(accountId: String, groupname: String? = nil, groupId: String? = nil, username: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.group.user.delete(AtlassianJiraContracts2.Group.User.Request.DeleteQuery(accountId: accountId, groupname: groupname, groupId: groupId, username: username))
    }
}
