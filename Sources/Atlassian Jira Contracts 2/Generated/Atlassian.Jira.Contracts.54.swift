public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issue: Issue.Interface, Sendable {
        public protocol Interface {
            var archive: AtlassianJiraContracts2.Issue.Archive { get }
            var bulk: AtlassianJiraContracts2.Issue.Bulk { get }
            var bulkfetch: AtlassianJiraContracts2.Issue.Bulkfetch { get }
            var createmeta: AtlassianJiraContracts2.Issue.Createmeta { get }
            var limit: AtlassianJiraContracts2.Issue.Limit { get }
            var picker: AtlassianJiraContracts2.Issue.Picker { get }
            var properties: AtlassianJiraContracts2.Issue.Properties { get }
            var unarchive: AtlassianJiraContracts2.Issue.Unarchive { get }
            var watching: AtlassianJiraContracts2.Issue.Watching { get }
            var agents: AtlassianJiraContracts2.Issue.Agents { get }
            var assignee: AtlassianJiraContracts2.Issue.Assignee { get }
            var changelog: AtlassianJiraContracts2.Issue.Changelog { get }
            var comment: AtlassianJiraContracts2.Issue.Comment { get }
            var editmeta: AtlassianJiraContracts2.Issue.Editmeta { get }
            var remotelink: AtlassianJiraContracts2.Issue.Remotelink { get }
            var transitions: AtlassianJiraContracts2.Issue.Transitions { get }
            var votes: AtlassianJiraContracts2.Issue.Votes { get }
            var watchers: AtlassianJiraContracts2.Issue.Watchers { get }
            var worklog: AtlassianJiraContracts2.Issue.Worklog { get }
            func create(
                _ query: AtlassianJiraContracts2.Issue.Request.CreateQuery,
                _ request: AtlassianJiraContracts2.Issue.Request.Create
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreatedIssue
            func get(issueIdOrKey: String, _ query: AtlassianJiraContracts2.Issue.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Issue
            func update(
                issueIdOrKey: String,
                _ query: AtlassianJiraContracts2.Issue.Request.UpdateQuery,
                _ request: AtlassianJiraContracts2.Issue.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.Issue?>
            func delete(issueIdOrKey: String, _ query: AtlassianJiraContracts2.Issue.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
            func attach(issueIdOrKey: String, _ request: AtlassianJiraContracts2.Issue.Request.Attach) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Attachment]
            func notify(issueIdOrKey: String, _ request: AtlassianJiraContracts2.Issue.Request.Notify) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issue: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Request.CreateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.Issue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/issue/createmeta", "rest/api/3/issue/picker")
        "rest/api/3/issue"
        \.issueIdOrKey
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/issue/archive", "rest/api/3/issue/unarchive")
        "rest/api/3/issue"
        \.issueIdOrKey
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Request.UpdateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Atlassian.Jira.Issue.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Atlassian.Jira.Issue.coder))), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issue.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issue"
        \.issueIdOrKey
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Attach: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "attachments"
        HTTP.Body.multipart(AtlassianJiraContracts2.Issue.Request.Attach.self)
    }
}

extension AtlassianJiraContracts2.Issue.Notify: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "notify"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Request.Notify.self)
    }
}

extension AtlassianJiraContracts2.Issue {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateHistory")
        public var updateHistory: Bool?
        @Named("preferFieldAssociatedErrors")
        public var preferFieldAssociatedErrors: Bool?
        @Named("notifyUsers")
        public var notifyUsers: Bool?

        public init(updateHistory: Bool? = nil, preferFieldAssociatedErrors: Bool? = nil, notifyUsers: Bool? = nil) {
            self.updateHistory = updateHistory
            self.preferFieldAssociatedErrors = preferFieldAssociatedErrors
            self.notifyUsers = notifyUsers
        }
    }
}

extension AtlassianJiraContracts2.Issue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fields: JSON?
        @Named("historyMetadata")
        public var historyMetadata: Atlassian.Jira.HistoryMetadata?
        public var properties: [Atlassian.Jira.EntityProperty]?
        public var transition: Atlassian.Jira.IssueTransition?
        public var update: [String: [Atlassian.Jira.FieldUpdateOperation]]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            fields: JSON? = nil,
            historyMetadata: Atlassian.Jira.HistoryMetadata? = nil,
            properties: [Atlassian.Jira.EntityProperty]? = nil,
            transition: Atlassian.Jira.IssueTransition? = nil,
            update: [String: [Atlassian.Jira.FieldUpdateOperation]]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.fields = fields
            self.historyMetadata = historyMetadata
            self.properties = properties
            self.transition = transition
            self.update = update
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: [String]?
        @Named("fieldsByKeys")
        public var fieldsByKeys: Bool?
        public var expand: String?
        public var properties: [String]?
        @Named("updateHistory")
        public var updateHistory: Bool?
        @Named("failFast")
        public var failFast: Bool?

        public init(fields: [String]? = nil, fieldsByKeys: Bool? = nil, expand: String? = nil, properties: [String]? = nil, updateHistory: Bool? = nil, failFast: Bool? = nil) {
            self.fields = fields
            self.fieldsByKeys = fieldsByKeys
            self.expand = expand
            self.properties = properties
            self.updateHistory = updateHistory
            self.failFast = failFast
        }
    }
}

extension AtlassianJiraContracts2.Issue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("notifyUsers")
        public var notifyUsers: Bool?
        @Named("overrideScreenSecurity")
        public var overrideScreenSecurity: Bool?
        @Named("overrideEditableFlag")
        public var overrideEditableFlag: Bool?
        @Named("returnIssue")
        public var returnIssue: Bool?
        public var expand: String?

        public init(notifyUsers: Bool? = nil, overrideScreenSecurity: Bool? = nil, overrideEditableFlag: Bool? = nil, returnIssue: Bool? = nil, expand: String? = nil) {
            self.notifyUsers = notifyUsers
            self.overrideScreenSecurity = overrideScreenSecurity
            self.overrideEditableFlag = overrideEditableFlag
            self.returnIssue = returnIssue
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Issue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var fields: JSON?
        @Named("historyMetadata")
        public var historyMetadata: Atlassian.Jira.HistoryMetadata?
        public var properties: [Atlassian.Jira.EntityProperty]?
        public var transition: Atlassian.Jira.IssueTransition?
        public var update: [String: [Atlassian.Jira.FieldUpdateOperation]]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            fields: JSON? = nil,
            historyMetadata: Atlassian.Jira.HistoryMetadata? = nil,
            properties: [Atlassian.Jira.EntityProperty]? = nil,
            transition: Atlassian.Jira.IssueTransition? = nil,
            update: [String: [Atlassian.Jira.FieldUpdateOperation]]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.fields = fields
            self.historyMetadata = historyMetadata
            self.properties = properties
            self.transition = transition
            self.update = update
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("deleteSubtasks")
        public var deleteSubtasks: AtlassianJiraContracts2.Issue.Request.DeleteQuery.DeleteSubtasks?
        @Named("notifyUsers")
        public var notifyUsers: Bool?

        public init(deleteSubtasks: AtlassianJiraContracts2.Issue.Request.DeleteQuery.DeleteSubtasks? = nil, notifyUsers: Bool? = nil) {
            self.deleteSubtasks = deleteSubtasks
            self.notifyUsers = notifyUsers
        }
    }
}

extension AtlassianJiraContracts2.Issue.Request {
    public struct Attach: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: [HTTP.Body.Multipart.File]

        public init(file: [HTTP.Body.Multipart.File] = []) {
            self.file = file
        }
    }
}

extension AtlassianJiraContracts2.Issue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notify: Hashable, Sendable, JSON.Coded {
        @Named("htmlBody")
        public var htmlBody: String?
        public var restrict: Atlassian.Jira.NotificationRecipientsRestrictions?
        public var subject: String?
        @Named("textBody")
        public var textBody: String?
        public var to: Atlassian.Jira.NotificationRecipients?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            htmlBody: String? = nil,
            restrict: Atlassian.Jira.NotificationRecipientsRestrictions? = nil,
            subject: String? = nil,
            textBody: String? = nil,
            to: Atlassian.Jira.NotificationRecipients? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.htmlBody = htmlBody
            self.restrict = restrict
            self.subject = subject
            self.textBody = textBody
            self.to = to
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issue.Request.DeleteQuery.DeleteSubtasks {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts2.Issue.Request.DeleteQuery {
    public enum DeleteSubtasks: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension AtlassianJiraContracts2.Issue.Request.Attach {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: files["file"] ?? [])
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !file.isEmpty { parts["file"] = file }
        return parts
    }
}

extension AtlassianJiraContracts2.Issue.Request.Attach {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
