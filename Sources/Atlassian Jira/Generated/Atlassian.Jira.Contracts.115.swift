public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.IssueStep {
    public struct PropertiesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
        package let propertyKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public func properties(_ propertyKey: String) -> Atlassian.Jira.Path.IssueStep.PropertiesStep { .init(contract: contract, issueIdOrKey: issueIdOrKey, propertyKey: propertyKey) }
}

extension Atlassian.Jira.Path.IssueStep.PropertiesStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.EntityProperty {
        try await self.contract.issue.properties.get(issueIdOrKey: self.issueIdOrKey, propertyKey: self.propertyKey)
    }

    public func set(_ request: JSON) async throws(Atlassian.Jira.Failure) { _ = try await self.contract.issue.properties.set(issueIdOrKey: self.issueIdOrKey, propertyKey: self.propertyKey, request) }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.issue.properties.delete(issueIdOrKey: self.issueIdOrKey, propertyKey: self.propertyKey) }

    public func setReply(_ request: JSON) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.issue.properties.set(issueIdOrKey: self.issueIdOrKey, propertyKey: self.propertyKey, request)
    }
}
