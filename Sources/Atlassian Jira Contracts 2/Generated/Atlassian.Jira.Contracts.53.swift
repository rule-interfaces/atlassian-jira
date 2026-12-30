public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Worklog: Worklog.Interface, Sendable {
        public protocol Interface {
            var move: AtlassianJiraContracts2.Issue.Worklog.Move { get }
            var properties: AtlassianJiraContracts2.Issue.Worklog.Properties { get }
            func list(issueIdOrKey: String, _ query: AtlassianJiraContracts2.Issue.Worklog.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfWorklogs
            func add(
                issueIdOrKey: String,
                _ query: AtlassianJiraContracts2.Issue.Worklog.Request.AddQuery,
                _ request: AtlassianJiraContracts2.Issue.Worklog.Request.Add
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Worklog
            func delete(
                issueIdOrKey: String,
                _ query: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2,
                _ request: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func get(issueIdOrKey: String, worklogId: String, _ query: AtlassianJiraContracts2.Issue.Worklog.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Worklog
            func update(
                issueIdOrKey: String,
                worklogId: String,
                _ query: AtlassianJiraContracts2.Issue.Worklog.Request.UpdateQuery,
                _ request: AtlassianJiraContracts2.Issue.Worklog.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Worklog
            func delete(issueIdOrKey: String, worklogId: String, _ query: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyWorklogIdQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Worklog.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "worklog"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Worklog.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "worklog"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Worklog.Request.AddQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Worklog.Request.Add.self)
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.DeleteIssueIdOrKeyQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("rest/api/3/issue/properties/{}")
        "rest/api/3/issue"
        \.issueIdOrKey
        "worklog"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/issue/createmeta/{}/issuetypes")
        "rest/api/3/issue"
        \.issueIdOrKey
        "worklog"
        \.worklogId
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Worklog.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issue"
        \.issueIdOrKey
        "worklog"
        \.worklogId
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Worklog.Request.UpdateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Worklog.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.DeleteIssueIdOrKeyWorklogId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issue"
        \.issueIdOrKey
        "worklog"
        \.worklogId
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyWorklogIdQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Worklog {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Worklog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("startedAfter")
        public var startedAfter: Int64?
        @Named("startedBefore")
        public var startedBefore: Int64?
        public var expand: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, startedAfter: Int64? = nil, startedBefore: Int64? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.startedAfter = startedAfter
            self.startedBefore = startedBefore
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddQuery: Hashable, Sendable, Form.Coded {
        @Named("notifyUsers")
        public var notifyUsers: Bool?
        @Named("adjustEstimate")
        public var adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.AddQuery.AdjustEstimate?
        @Named("newEstimate")
        public var newEstimate: String?
        @Named("reduceBy")
        public var reduceBy: String?
        public var expand: String?
        @Named("overrideEditableFlag")
        public var overrideEditableFlag: Bool?

        public init(
            notifyUsers: Bool? = nil,
            adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.AddQuery.AdjustEstimate? = nil,
            newEstimate: String? = nil,
            reduceBy: String? = nil,
            expand: String? = nil,
            overrideEditableFlag: Bool? = nil
        ) {
            self.notifyUsers = notifyUsers
            self.adjustEstimate = adjustEstimate
            self.newEstimate = newEstimate
            self.reduceBy = reduceBy
            self.expand = expand
            self.overrideEditableFlag = overrideEditableFlag
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var author: Atlassian.Jira.UserDetails?
        public var comment: JSON?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("issueId")
        public var issueId: String?
        public var properties: [Atlassian.Jira.EntityProperty]?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeSpent")
        public var timeSpent: String?
        @Named("timeSpentSeconds")
        public var timeSpentSeconds: Int64?
        @Named("updateAuthor")
        public var updateAuthor: Atlassian.Jira.UserDetails?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: Atlassian.Jira.Visibility?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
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
        ) {
            self.author = author
            self.comment = comment
            self.created = created
            self.id = id
            self.issueId = issueId
            self.properties = properties
            self.`self` = _self
            self.started = started
            self.timeSpent = timeSpent
            self.timeSpentSeconds = timeSpentSeconds
            self.updateAuthor = updateAuthor
            self.updated = updated
            self.visibility = visibility
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteIssueIdOrKeyQuery2: Hashable, Sendable, Form.Coded {
        @Named("adjustEstimate")
        public var adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2.AdjustEstimate?
        @Named("overrideEditableFlag")
        public var overrideEditableFlag: Bool?

        public init(adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2.AdjustEstimate? = nil, overrideEditableFlag: Bool? = nil) {
            self.adjustEstimate = adjustEstimate
            self.overrideEditableFlag = overrideEditableFlag
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteIssueIdOrKeyQuery: Hashable, Sendable, JSON.Coded {
        public var ids: [Int64]

        public init(ids: [Int64]) {
            self.ids = ids
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("notifyUsers")
        public var notifyUsers: Bool?
        @Named("adjustEstimate")
        public var adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.UpdateQuery.AdjustEstimate?
        @Named("newEstimate")
        public var newEstimate: String?
        public var expand: String?
        @Named("overrideEditableFlag")
        public var overrideEditableFlag: Bool?

        public init(
            notifyUsers: Bool? = nil,
            adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.UpdateQuery.AdjustEstimate? = nil,
            newEstimate: String? = nil,
            expand: String? = nil,
            overrideEditableFlag: Bool? = nil
        ) {
            self.notifyUsers = notifyUsers
            self.adjustEstimate = adjustEstimate
            self.newEstimate = newEstimate
            self.expand = expand
            self.overrideEditableFlag = overrideEditableFlag
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var author: Atlassian.Jira.UserDetails?
        public var comment: JSON?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("issueId")
        public var issueId: String?
        public var properties: [Atlassian.Jira.EntityProperty]?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeSpent")
        public var timeSpent: String?
        @Named("timeSpentSeconds")
        public var timeSpentSeconds: Int64?
        @Named("updateAuthor")
        public var updateAuthor: Atlassian.Jira.UserDetails?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: Atlassian.Jira.Visibility?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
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
        ) {
            self.author = author
            self.comment = comment
            self.created = created
            self.id = id
            self.issueId = issueId
            self.properties = properties
            self.`self` = _self
            self.started = started
            self.timeSpent = timeSpent
            self.timeSpentSeconds = timeSpentSeconds
            self.updateAuthor = updateAuthor
            self.updated = updated
            self.visibility = visibility
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteIssueIdOrKeyWorklogIdQuery: Hashable, Sendable, Form.Coded {
        @Named("notifyUsers")
        public var notifyUsers: Bool?
        @Named("adjustEstimate")
        public var adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyWorklogIdQuery.AdjustEstimate?
        @Named("newEstimate")
        public var newEstimate: String?
        @Named("increaseBy")
        public var increaseBy: String?
        @Named("overrideEditableFlag")
        public var overrideEditableFlag: Bool?

        public init(
            notifyUsers: Bool? = nil,
            adjustEstimate: AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyWorklogIdQuery.AdjustEstimate? = nil,
            newEstimate: String? = nil,
            increaseBy: String? = nil,
            overrideEditableFlag: Bool? = nil
        ) {
            self.notifyUsers = notifyUsers
            self.adjustEstimate = adjustEstimate
            self.newEstimate = newEstimate
            self.increaseBy = increaseBy
            self.overrideEditableFlag = overrideEditableFlag
        }
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request.AddQuery.AdjustEstimate {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request.AddQuery {
    public enum AdjustEstimate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case leave
        case manual
        case auto
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2.AdjustEstimate {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyQuery2 {
    public enum AdjustEstimate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case leave
        case auto
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request.UpdateQuery.AdjustEstimate {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request.UpdateQuery {
    public enum AdjustEstimate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case leave
        case manual
        case auto
    }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyWorklogIdQuery.AdjustEstimate {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts2.Issue.Worklog.Request.DeleteIssueIdOrKeyWorklogIdQuery {
    public enum AdjustEstimate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case leave
        case manual
        case auto
    }
}
