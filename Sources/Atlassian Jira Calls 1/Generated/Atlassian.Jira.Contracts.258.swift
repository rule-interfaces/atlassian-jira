import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.User {
    public struct Groups: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var groups: Atlassian.Jira.Path.User.Groups { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Groups {
    public func list(accountId: String, username: String? = nil, key: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.GroupName] {
        try await self.contract.user.groups.list(AtlassianJiraContracts4.User.Groups.Request.ListQuery(accountId: accountId, username: username, key: key))
    }
}
