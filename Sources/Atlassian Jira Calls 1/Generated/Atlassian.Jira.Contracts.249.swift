import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path {
    public struct User: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var user: Atlassian.Jira.Path.User { .init(contract: contract) }
}

extension Atlassian.Jira.Path.User {
    public func get(accountId: String? = nil, username: String? = nil, key: String? = nil, expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.User {
        try await self.contract.user.get(AtlassianJiraContracts4.User.Request.GetQuery(accountId: accountId, username: username, key: key, expand: expand))
    }

    public func create(
        emailAddress: String,
        products: [String],
        applicationKeys: [String]? = nil,
        displayName: String? = nil,
        key: String? = nil,
        name: String? = nil,
        password: String? = nil,
        self _self: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.User {
        try await self.contract.user.create(
            AtlassianJiraContracts4.User.Request.Create(
                emailAddress: emailAddress,
                products: products,
                applicationKeys: applicationKeys,
                displayName: displayName,
                key: key,
                name: name,
                password: password,
                self: _self,
                additional: additional
            )
        ).body
    }

    public func delete(accountId: String, username: String? = nil, key: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.user.delete(AtlassianJiraContracts4.User.Request.DeleteQuery(accountId: accountId, username: username, key: key))
    }

    public func createReply(
        emailAddress: String,
        products: [String],
        applicationKeys: [String]? = nil,
        displayName: String? = nil,
        key: String? = nil,
        name: String? = nil,
        password: String? = nil,
        self _self: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.User> {
        try await self.contract.user.create(
            AtlassianJiraContracts4.User.Request.Create(
                emailAddress: emailAddress,
                products: products,
                applicationKeys: applicationKeys,
                displayName: displayName,
                key: key,
                name: name,
                password: password,
                self: _self,
                additional: additional
            )
        )
    }
}
