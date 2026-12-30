public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path {
    public struct IssueLinkStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let linkId: String
    }
}

extension Atlassian.Jira.Path {
    public func issueLink(_ linkId: String) -> Atlassian.Jira.Path.IssueLinkStep { .init(contract: contract, linkId: linkId) }
}

extension Atlassian.Jira.Path.IssueLinkStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLink { try await self.contract.issueLink.get(linkId: self.linkId) }

    public func delete() async throws(Atlassian.Jira.Failure) { _ = try await self.contract.issueLink.delete(linkId: self.linkId) }

    public func deleteReply() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> { try await self.contract.issueLink.delete(linkId: self.linkId) }
}
