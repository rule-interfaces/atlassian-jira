public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON

extension Atlassian.Jira.Path.IssueStep {
    public struct Worklog: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var worklog: Atlassian.Jira.Path.IssueStep.Worklog { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Worklog {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        startedAfter: Int64? = nil,
        startedBefore: Int64? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfWorklogs {
        try await self.contract.issue.worklog.list(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Worklog.Request.ListQuery(startAt: startAt, maxResults: maxResults, startedAfter: startedAfter, startedBefore: startedBefore, expand: expand)
        )
    }

    public func add(
        notifyUsers: Bool? = nil,
        adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.AddQuery.AdjustEstimate? = nil,
        newEstimate: String? = nil,
        reduceBy: String? = nil,
        expand: String? = nil,
        overrideEditableFlag: Bool? = nil,
        author: Atlassian.Jira.UserDetails? = nil,
        comment: JSON? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        issueId: String? = nil,
        properties: [Atlassian.Jira.EntityProperty]? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeSpent: String? = nil,
        timeSpentSeconds: Int64? = nil,
        updateAuthor: Atlassian.Jira.UserDetails? = nil,
        updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        visibility: Atlassian.Jira.Visibility? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Worklog {
        try await self.contract.issue.worklog.add(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Worklog.Request.AddQuery(
                notifyUsers: notifyUsers,
                adjustEstimate: adjustEstimate,
                newEstimate: newEstimate,
                reduceBy: reduceBy,
                expand: expand,
                overrideEditableFlag: overrideEditableFlag
            ),
            AtlassianJiraContracts2.Issue.Worklog.Request.Add(
                author: author,
                comment: comment,
                created: created,
                id: id,
                issueId: issueId,
                properties: properties,
                self: _self,
                started: started,
                timeSpent: timeSpent,
                timeSpentSeconds: timeSpentSeconds,
                updateAuthor: updateAuthor,
                updated: updated,
                visibility: visibility,
                additional: additional
            )
        )
    }

    public func delete(
        ids: [Int64],
        adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2.AdjustEstimate? = nil,
        overrideEditableFlag: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) {
        _ = try await self.contract.issue.worklog.delete(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2(adjustEstimate: adjustEstimate, overrideEditableFlag: overrideEditableFlag),
            AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery(ids: ids)
        )
    }

    public func deleteReply(
        ids: [Int64],
        adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2.AdjustEstimate? = nil,
        overrideEditableFlag: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.issue.worklog.delete(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2(adjustEstimate: adjustEstimate, overrideEditableFlag: overrideEditableFlag),
            AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery(ids: ids)
        )
    }
}
