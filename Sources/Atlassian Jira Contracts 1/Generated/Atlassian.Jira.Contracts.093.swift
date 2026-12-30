public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Field.Option {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issue: Issue.Interface, Sendable {
        public protocol Interface {
            func delete(
                fieldId: String,
                optionId: Int64,
                _ query: AtlassianJiraContracts1.Field.Option.Issue.Request.DeleteQuery
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult?>
        }
    }
}

extension AtlassianJiraContracts1.Field.Option.Issue: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Option.Issue.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/field"
        \.fieldId
        "option"
        \.optionId
        "issue"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Option.Issue.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult.Codec>>>, Atlassian.Jira.Failure.Refusal>
    {
        .init(
            HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult.coder)), redirects: true),
            or: Atlassian.Jira.Failure.refusal
        )
    }
}

extension AtlassianJiraContracts1.Field.Option.Issue {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Option.Issue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("replaceWith")
        public var replaceWith: Int64?
        public var jql: String?
        @Named("overrideScreenSecurity")
        public var overrideScreenSecurity: Bool?
        @Named("overrideEditableFlag")
        public var overrideEditableFlag: Bool?

        public init(replaceWith: Int64? = nil, jql: String? = nil, overrideScreenSecurity: Bool? = nil, overrideEditableFlag: Bool? = nil) {
            self.replaceWith = replaceWith
            self.jql = jql
            self.overrideScreenSecurity = overrideScreenSecurity
            self.overrideEditableFlag = overrideEditableFlag
        }
    }
}
