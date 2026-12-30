import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.User {
    public struct Columns: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var columns: Atlassian.Jira.Path.User.Columns { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Columns {
    public func list(accountId: String? = nil, username: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ColumnItem] {
        try await self.contract.user.columns.list(AtlassianJiraContracts4.User.Columns.Request.ListQuery(accountId: accountId, username: username))
    }

    public func set(accountId: String? = nil, columns: [String]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.user.columns.set(AtlassianJiraContracts4.User.Columns.Request.SetQuery(accountId: accountId), AtlassianJiraContracts4.User.Columns.Request.Set(columns: columns))
    }

    public func delete(accountId: String? = nil, username: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.user.columns.delete(AtlassianJiraContracts4.User.Columns.Request.DeleteQuery(accountId: accountId, username: username))
    }
}
