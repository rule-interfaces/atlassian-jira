import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.Issue {
    public struct PropertiesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let propertyKey: String
    }
}

extension Atlassian.Jira.Path.Issue {
    public func properties(_ propertyKey: String) -> Atlassian.Jira.Path.Issue.PropertiesStep { .init(contract: contract, propertyKey: propertyKey) }
}

extension Atlassian.Jira.Path.Issue.PropertiesStep {
    public func update(expression: String? = nil, filter: Atlassian.Jira.IssueFilterForBulkPropertySet? = nil, value: JSON? = nil) async throws(Atlassian.Jira.Failure) {
        _ = try await self.contract.issue.properties.update(
            propertyKey: self.propertyKey,
            AtlassianJiraContracts2.Issue.Properties.Request.Update(expression: expression, filter: filter, value: value)
        )
    }

    public func delete(currentValue: JSON? = nil, entityIds: [Int64]? = nil) async throws(Atlassian.Jira.Failure) {
        _ = try await self.contract.issue.properties.delete(
            propertyKey: self.propertyKey,
            AtlassianJiraContracts2.Issue.Properties.Request.DeletePropertyKey(currentValue: currentValue, entityIds: entityIds)
        )
    }

    public func updateReply(
        expression: String? = nil,
        filter: Atlassian.Jira.IssueFilterForBulkPropertySet? = nil,
        value: JSON? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.issue.properties.update(propertyKey: self.propertyKey, AtlassianJiraContracts2.Issue.Properties.Request.Update(expression: expression, filter: filter, value: value))
    }

    public func deleteReply(currentValue: JSON? = nil, entityIds: [Int64]? = nil) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.issue.properties.delete(
            propertyKey: self.propertyKey,
            AtlassianJiraContracts2.Issue.Properties.Request.DeletePropertyKey(currentValue: currentValue, entityIds: entityIds)
        )
    }
}
