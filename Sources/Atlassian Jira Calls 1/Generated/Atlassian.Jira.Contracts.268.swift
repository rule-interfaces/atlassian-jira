public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.User {
    public struct PropertiesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let propertyKey: String
    }
}

extension Atlassian.Jira.Path.User {
    public func properties(_ propertyKey: String) -> Atlassian.Jira.Path.User.PropertiesStep { .init(contract: contract, propertyKey: propertyKey) }
}

extension Atlassian.Jira.Path.User.PropertiesStep {
    public func get(accountId: String? = nil, userKey: String? = nil, username: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.EntityProperty {
        try await self.contract.user.properties.get(propertyKey: self.propertyKey, AtlassianJiraContracts4.User.Properties.Request.GetQuery(accountId: accountId, userKey: userKey, username: username))
    }

    public func set(_ query: AtlassianJiraContracts4.User.Properties.Request.SetQuery, _ request: JSON) async throws(Atlassian.Jira.Failure) {
        _ = try await self.contract.user.properties.set(propertyKey: self.propertyKey, query, request)
    }

    public func delete(accountId: String? = nil, userKey: String? = nil, username: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.user.properties.delete(
            propertyKey: self.propertyKey,
            AtlassianJiraContracts4.User.Properties.Request.DeleteQuery(accountId: accountId, userKey: userKey, username: username)
        )
    }

    public func setReply(
        _ query: AtlassianJiraContracts4.User.Properties.Request.SetQuery,
        _ request: JSON
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.user.properties.set(propertyKey: self.propertyKey, query, request)
    }
}
