public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON

extension Atlassian.Jira.Path.IssueStep {
    public struct CommentStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
        package let id: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public func comment(_ id: String) -> Atlassian.Jira.Path.IssueStep.CommentStep { .init(contract: contract, issueIdOrKey: issueIdOrKey, id: id) }
}

extension Atlassian.Jira.Path.IssueStep.CommentStep {
    public func get(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Comment {
        try await self.contract.issue.comment.get(issueIdOrKey: self.issueIdOrKey, id: self.id, AtlassianJiraContracts2.Issue.Comment.Request.GetQuery(expand: expand))
    }

    public func update(
        notifyUsers: Bool? = nil,
        overrideEditableFlag: Bool? = nil,
        expand: String? = nil,
        author: Atlassian.Jira.UserDetails? = nil,
        body: JSON? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        jsdAuthorCanSeeRequest: Bool? = nil,
        jsdPublic: Bool? = nil,
        properties: [Atlassian.Jira.EntityProperty]? = nil,
        renderedBody: String? = nil,
        self _self: String? = nil,
        updateAuthor: Atlassian.Jira.UserDetails? = nil,
        updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        visibility: Atlassian.Jira.Visibility? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Comment {
        try await self.contract.issue.comment.update(
            issueIdOrKey: self.issueIdOrKey,
            id: self.id,
            AtlassianJiraContracts2.Issue.Comment.Request.UpdateQuery(notifyUsers: notifyUsers, overrideEditableFlag: overrideEditableFlag, expand: expand),
            AtlassianJiraContracts2.Issue.Comment.Request.Update(
                author: author,
                body: body,
                created: created,
                id: id,
                jsdAuthorCanSeeRequest: jsdAuthorCanSeeRequest,
                jsdPublic: jsdPublic,
                properties: properties,
                renderedBody: renderedBody,
                self: _self,
                updateAuthor: updateAuthor,
                updated: updated,
                visibility: visibility,
                additional: additional
            )
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.issue.comment.delete(issueIdOrKey: self.issueIdOrKey, id: self.id) }
}
