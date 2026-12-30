public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.IssueStep.Worklog {
    public struct Move: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep.Worklog {
    public var move: Atlassian.Jira.Path.IssueStep.Worklog.Move { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Worklog.Move {
    public func callAsFunction(
        adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery.AdjustEstimate? = nil,
        overrideEditableFlag: Bool? = nil,
        ids: [Int64]? = nil,
        issueIdOrKey: String? = nil
    ) async throws(Atlassian.Jira.Failure) {
        _ = try await self.contract.issue.worklog.move(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery(adjustEstimate: adjustEstimate, overrideEditableFlag: overrideEditableFlag),
            AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunction(ids: ids, issueIdOrKey: issueIdOrKey)
        )
    }

    public func reply(
        adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery.AdjustEstimate? = nil,
        overrideEditableFlag: Bool? = nil,
        ids: [Int64]? = nil,
        issueIdOrKey: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.issue.worklog.move(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery(adjustEstimate: adjustEstimate, overrideEditableFlag: overrideEditableFlag),
            AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunction(ids: ids, issueIdOrKey: issueIdOrKey)
        )
    }
}
