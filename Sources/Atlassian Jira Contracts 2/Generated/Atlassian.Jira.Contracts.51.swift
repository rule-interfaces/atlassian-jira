public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issue.Worklog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Move: Move.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                issueIdOrKey: String,
                _ query: AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Move: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Worklog.Move.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "worklog/move"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Move {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("adjustEstimate")
        public var adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery.AdjustEstimate?
        @Named("overrideEditableFlag")
        public var overrideEditableFlag: Bool?

        public init(adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery.AdjustEstimate? = nil, overrideEditableFlag: Bool? = nil) {
            self.adjustEstimate = adjustEstimate
            self.overrideEditableFlag = overrideEditableFlag
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var ids: [Int64]?
        @Named("issueIdOrKey")
        public var issueIdOrKey: String?

        public init(ids: [Int64]? = nil, issueIdOrKey: String? = nil) {
            self.ids = ids
            self.issueIdOrKey = issueIdOrKey
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery.AdjustEstimate {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts2.Issue.Worklog.Move.RequestValues.CallAsFunctionQuery {
    public enum AdjustEstimate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case leave
        case auto
    }
}
