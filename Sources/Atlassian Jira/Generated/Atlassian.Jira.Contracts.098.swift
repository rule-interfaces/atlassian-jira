public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path {
    public struct IssueStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path {
    public func issue(_ issueIdOrKey: String) -> Atlassian.Jira.Path.IssueStep { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep {
    public func get(
        fields: [String]? = nil,
        fieldsByKeys: Bool? = nil,
        expand: String? = nil,
        properties: [String]? = nil,
        updateHistory: Bool? = nil,
        failFast: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Issue {
        try await self.contract.issue.get(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Request.GetQuery(fields: fields, fieldsByKeys: fieldsByKeys, expand: expand, properties: properties, updateHistory: updateHistory, failFast: failFast)
        )
    }

    public func update(
        notifyUsers: Bool? = nil,
        overrideScreenSecurity: Bool? = nil,
        overrideEditableFlag: Bool? = nil,
        returnIssue: Bool? = nil,
        expand: String? = nil,
        fields: JSON? = nil,
        historyMetadata: Atlassian.Jira.HistoryMetadata? = nil,
        properties: [Atlassian.Jira.EntityProperty]? = nil,
        transition: Atlassian.Jira.IssueTransition? = nil,
        update: [String: [Atlassian.Jira.FieldUpdateOperation]]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Issue? {
        try await self.contract.issue.update(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Request.UpdateQuery(
                notifyUsers: notifyUsers,
                overrideScreenSecurity: overrideScreenSecurity,
                overrideEditableFlag: overrideEditableFlag,
                returnIssue: returnIssue,
                expand: expand
            ),
            AtlassianJiraContracts2.Issue.Request.Update(fields: fields, historyMetadata: historyMetadata, properties: properties, transition: transition, update: update, additional: additional)
        ).body
    }

    public func delete(deleteSubtasks: AtlassianJiraContracts2.Issue.Request.DeleteQuery.DeleteSubtasks? = nil, notifyUsers: Bool? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issue.delete(issueIdOrKey: self.issueIdOrKey, AtlassianJiraContracts2.Issue.Request.DeleteQuery(deleteSubtasks: deleteSubtasks, notifyUsers: notifyUsers))
    }

    public func attach(file: [HTTP.Body.Multipart.File] = []) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Attachment] {
        try await self.contract.issue.attach(issueIdOrKey: self.issueIdOrKey, AtlassianJiraContracts2.Issue.Request.Attach(file: file))
    }

    public func notify(
        htmlBody: String? = nil,
        restrict: Atlassian.Jira.NotificationRecipientsRestrictions? = nil,
        subject: String? = nil,
        textBody: String? = nil,
        to: Atlassian.Jira.NotificationRecipients? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issue.notify(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Request.Notify(htmlBody: htmlBody, restrict: restrict, subject: subject, textBody: textBody, to: to, additional: additional)
        )
    }

    public func updateReply(
        notifyUsers: Bool? = nil,
        overrideScreenSecurity: Bool? = nil,
        overrideEditableFlag: Bool? = nil,
        returnIssue: Bool? = nil,
        expand: String? = nil,
        fields: JSON? = nil,
        historyMetadata: Atlassian.Jira.HistoryMetadata? = nil,
        properties: [Atlassian.Jira.EntityProperty]? = nil,
        transition: Atlassian.Jira.IssueTransition? = nil,
        update: [String: [Atlassian.Jira.FieldUpdateOperation]]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.Issue?> {
        try await self.contract.issue.update(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Request.UpdateQuery(
                notifyUsers: notifyUsers,
                overrideScreenSecurity: overrideScreenSecurity,
                overrideEditableFlag: overrideEditableFlag,
                returnIssue: returnIssue,
                expand: expand
            ),
            AtlassianJiraContracts2.Issue.Request.Update(fields: fields, historyMetadata: historyMetadata, properties: properties, transition: transition, update: update, additional: additional)
        )
    }
}
