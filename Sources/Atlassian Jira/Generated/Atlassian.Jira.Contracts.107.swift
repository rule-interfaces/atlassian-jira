public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON

extension Atlassian.Jira.Path.IssueStep {
    public struct Comment: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var comment: Atlassian.Jira.Path.IssueStep.Comment { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Comment {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, orderBy: String? = nil, expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfComments {
        try await self.contract.issue.comment.list(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Comment.Request.ListQuery(startAt: startAt, maxResults: maxResults, orderBy: orderBy, expand: expand)
        )
    }

    public func add(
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
        try await self.contract.issue.comment.add(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Comment.Request.AddQuery(expand: expand),
            AtlassianJiraContracts2.Issue.Comment.Request.Add(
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
}
