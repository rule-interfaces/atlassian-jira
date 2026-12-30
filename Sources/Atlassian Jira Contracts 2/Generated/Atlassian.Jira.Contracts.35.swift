public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issue.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Multi: Multi.Interface, Sendable {
        public protocol Interface {
            func set(_ request: AtlassianJiraContracts2.Issue.Properties.Multi.Request.Set) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension AtlassianJiraContracts2.Issue.Properties.Multi: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Properties.Multi.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue/properties/multi"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Properties.Multi.Request.Set.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issue.Properties.Multi {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Properties.Multi.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var issues: [Atlassian.Jira.IssueEntityPropertiesForMultiUpdate]?

        public init(issues: [Atlassian.Jira.IssueEntityPropertiesForMultiUpdate]? = nil) {
            self.issues = issues
        }
    }
}
