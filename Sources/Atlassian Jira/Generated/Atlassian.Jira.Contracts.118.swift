public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON

extension Atlassian.Jira.Path.IssueStep {
    public struct WorklogStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
        package let worklogId: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public func worklog(_ worklogId: String) -> Atlassian.Jira.Path.IssueStep.WorklogStep { .init(contract: contract, issueIdOrKey: issueIdOrKey, worklogId: worklogId) }
}

extension Atlassian.Jira.Path.IssueStep.WorklogStep {
    public func get(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Worklog {
        try await self.contract.issue.worklog.get(issueIdOrKey: self.issueIdOrKey, worklogId: self.worklogId, AtlassianJiraContracts2.Issue.Worklog.Request.GetQuery(expand: expand))
    }

    public func update(
        notifyUsers: Bool? = nil,
        adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.UpdateQuery.AdjustEstimate? = nil,
        newEstimate: String? = nil,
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
        try await self.contract.issue.worklog.update(
            issueIdOrKey: self.issueIdOrKey,
            worklogId: self.worklogId,
            AtlassianJiraContracts2.Issue.Worklog.Request.UpdateQuery(
                notifyUsers: notifyUsers,
                adjustEstimate: adjustEstimate,
                newEstimate: newEstimate,
                expand: expand,
                overrideEditableFlag: overrideEditableFlag
            ),
            AtlassianJiraContracts2.Issue.Worklog.Request.Update(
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
        notifyUsers: Bool? = nil,
        adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyWorklogIdQuery.AdjustEstimate? = nil,
        newEstimate: String? = nil,
        increaseBy: String? = nil,
        overrideEditableFlag: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issue.worklog.delete(
            issueIdOrKey: self.issueIdOrKey,
            worklogId: self.worklogId,
            AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyWorklogIdQuery(
                notifyUsers: notifyUsers,
                adjustEstimate: adjustEstimate,
                newEstimate: newEstimate,
                increaseBy: increaseBy,
                overrideEditableFlag: overrideEditableFlag
            )
        )
    }
}
