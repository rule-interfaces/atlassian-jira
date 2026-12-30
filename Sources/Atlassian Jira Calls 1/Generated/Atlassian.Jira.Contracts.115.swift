import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.Issue.Properties {
    public struct Multi: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue.Properties {
    public var multi: Atlassian.Jira.Path.Issue.Properties.Multi { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Properties.Multi {
    public func set(issues: [Atlassian.Jira.IssueEntityPropertiesForMultiUpdate]? = nil) async throws(Atlassian.Jira.Failure) {
        _ = try await self.contract.issue.properties.multi.set(AtlassianJiraContracts2.Issue.Properties.Multi.Request.Set(issues: issues))
    }

    public func setReply(issues: [Atlassian.Jira.IssueEntityPropertiesForMultiUpdate]? = nil) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.issue.properties.multi.set(AtlassianJiraContracts2.Issue.Properties.Multi.Request.Set(issues: issues))
    }
}
