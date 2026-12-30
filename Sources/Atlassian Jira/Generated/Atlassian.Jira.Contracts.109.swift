public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.IssueStep {
    public struct Remotelink: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var remotelink: Atlassian.Jira.Path.IssueStep.Remotelink { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Remotelink {
    public func get(globalId: String? = nil) async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts2.Issue.Remotelink.Reply.GetIssueIdOrKeyQuery {
        try await self.contract.issue.remotelink.get(issueIdOrKey: self.issueIdOrKey, AtlassianJiraContracts2.Issue.Remotelink.Request.GetIssueIdOrKeyQuery(globalId: globalId))
    }

    public func create(
        object: Atlassian.Jira.RemoteObject,
        application: Atlassian.Jira.Application? = nil,
        globalId: String? = nil,
        relationship: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.RemoteIssueLinkIdentifies {
        try await self.contract.issue.remotelink.create(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Remotelink.Request.Create(object: object, application: application, globalId: globalId, relationship: relationship, additional: additional)
        ).body
    }

    public func delete(globalId: String) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issue.remotelink.delete(issueIdOrKey: self.issueIdOrKey, AtlassianJiraContracts2.Issue.Remotelink.Request.DeleteIssueIdOrKeyQuery(globalId: globalId))
    }

    public func createReply(
        object: Atlassian.Jira.RemoteObject,
        application: Atlassian.Jira.Application? = nil,
        globalId: String? = nil,
        relationship: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.RemoteIssueLinkIdentifies> {
        try await self.contract.issue.remotelink.create(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Remotelink.Request.Create(object: object, application: application, globalId: globalId, relationship: relationship, additional: additional)
        )
    }
}
