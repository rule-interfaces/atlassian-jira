import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.User.Bulk {
    public struct Migration: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User.Bulk {
    public var migration: Atlassian.Jira.Path.User.Bulk.Migration { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Bulk.Migration {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, username: [String]? = nil, key: [String]? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.UserMigration] {
        try await self.contract.user.bulk.migration.list(AtlassianJiraContracts4.User.Bulk.Migration.Request.ListQuery(startAt: startAt, maxResults: maxResults, username: username, key: key))
    }
}
