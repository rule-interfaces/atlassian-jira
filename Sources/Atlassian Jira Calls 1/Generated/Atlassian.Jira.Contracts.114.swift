import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.Issue {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue {
    public var properties: Atlassian.Jira.Path.Issue.Properties { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Properties {
    public func set(entitiesIds: [Int64]? = nil, properties: [String: JSON]? = nil) async throws(Atlassian.Jira.Failure) {
        _ = try await self.contract.issue.properties.set(AtlassianJiraContracts2.Issue.Properties.Request.SetRequest(entitiesIds: entitiesIds, properties: properties))
    }

    public func setReply(entitiesIds: [Int64]? = nil, properties: [String: JSON]? = nil) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.issue.properties.set(AtlassianJiraContracts2.Issue.Properties.Request.SetRequest(entitiesIds: entitiesIds, properties: properties))
    }
}
