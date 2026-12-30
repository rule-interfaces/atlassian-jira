import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var properties: Atlassian.Jira.Path.User.Properties { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User.Properties {
    public func list(accountId: String? = nil, userKey: String? = nil, username: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys {
        try await self.contract.user.properties.list(AtlassianJiraContracts4.User.Properties.Request.ListQuery(accountId: accountId, userKey: userKey, username: username))
    }
}
