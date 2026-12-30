public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssueLink: IssueLink.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AtlassianJiraContracts2.IssueLink.Request.Create) async throws(Atlassian.Jira.Failure)
            func get(linkId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLink
            func delete(linkId: String) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension AtlassianJiraContracts2.IssueLink: HTTP.Interface {}

extension AtlassianJiraContracts2.IssueLink.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issueLink"
        HTTP.Body.json(AtlassianJiraContracts2.IssueLink.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.IssueLink.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issueLink"
        \.linkId
    }
}

extension AtlassianJiraContracts2.IssueLink.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issueLink"
        \.linkId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.IssueLink {
    public enum Request {}
}

extension AtlassianJiraContracts2.IssueLink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("inwardIssue")
        public var inwardIssue: Atlassian.Jira.LinkedIssue
        @Named("outwardIssue")
        public var outwardIssue: Atlassian.Jira.LinkedIssue
        public var type: Atlassian.Jira.IssueLinkType
        public var comment: Atlassian.Jira.Comment?

        @inline(never)
        public init(inwardIssue: Atlassian.Jira.LinkedIssue, outwardIssue: Atlassian.Jira.LinkedIssue, type: Atlassian.Jira.IssueLinkType, comment: Atlassian.Jira.Comment? = nil) {
            self.inwardIssue = inwardIssue
            self.outwardIssue = outwardIssue
            self.type = type
            self.comment = comment
        }
    }
}
