public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comment: Comment.Interface, Sendable {
        public protocol Interface {
            func list(issueIdOrKey: String, _ query: AtlassianJiraContracts2.Issue.Comment.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfComments
            func add(
                issueIdOrKey: String,
                _ query: AtlassianJiraContracts2.Issue.Comment.Request.AddQuery,
                _ request: AtlassianJiraContracts2.Issue.Comment.Request.Add
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Comment
            func get(issueIdOrKey: String, id: String, _ query: AtlassianJiraContracts2.Issue.Comment.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Comment
            func update(
                issueIdOrKey: String,
                id: String,
                _ query: AtlassianJiraContracts2.Issue.Comment.Request.UpdateQuery,
                _ request: AtlassianJiraContracts2.Issue.Comment.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Comment
            func delete(issueIdOrKey: String, id: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issue.Comment: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Comment.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "comment"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Comment.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Comment.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "comment"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Comment.Request.AddQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Comment.Request.Add.self)
    }
}

extension AtlassianJiraContracts2.Issue.Comment.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/issue/createmeta/{}/issuetypes")
        "rest/api/3/issue"
        \.issueIdOrKey
        "comment"
        \.id
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Comment.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Comment.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issue"
        \.issueIdOrKey
        "comment"
        \.id
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Comment.Request.UpdateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Comment.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issue.Comment.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issue"
        \.issueIdOrKey
        "comment"
        \.id
    }
}

extension AtlassianJiraContracts2.Issue.Comment {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Comment.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("orderBy")
        public var orderBy: String?
        public var expand: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, orderBy: String? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.orderBy = orderBy
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Issue.Comment.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Issue.Comment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var author: Atlassian.Jira.UserDetails?
        public var body: JSON?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("jsdAuthorCanSeeRequest")
        public var jsdAuthorCanSeeRequest: Bool?
        @Named("jsdPublic")
        public var jsdPublic: Bool?
        public var properties: [Atlassian.Jira.EntityProperty]?
        @Named("renderedBody")
        public var renderedBody: String?
        public var `self`: String?
        @Named("updateAuthor")
        public var updateAuthor: Atlassian.Jira.UserDetails?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: Atlassian.Jira.Visibility?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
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
        ) {
            self.author = author
            self.body = body
            self.created = created
            self.id = id
            self.jsdAuthorCanSeeRequest = jsdAuthorCanSeeRequest
            self.jsdPublic = jsdPublic
            self.properties = properties
            self.renderedBody = renderedBody
            self.`self` = _self
            self.updateAuthor = updateAuthor
            self.updated = updated
            self.visibility = visibility
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issue.Comment.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Issue.Comment.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("notifyUsers")
        public var notifyUsers: Bool?
        @Named("overrideEditableFlag")
        public var overrideEditableFlag: Bool?
        public var expand: String?

        public init(notifyUsers: Bool? = nil, overrideEditableFlag: Bool? = nil, expand: String? = nil) {
            self.notifyUsers = notifyUsers
            self.overrideEditableFlag = overrideEditableFlag
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Issue.Comment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var author: Atlassian.Jira.UserDetails?
        public var body: JSON?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("jsdAuthorCanSeeRequest")
        public var jsdAuthorCanSeeRequest: Bool?
        @Named("jsdPublic")
        public var jsdPublic: Bool?
        public var properties: [Atlassian.Jira.EntityProperty]?
        @Named("renderedBody")
        public var renderedBody: String?
        public var `self`: String?
        @Named("updateAuthor")
        public var updateAuthor: Atlassian.Jira.UserDetails?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: Atlassian.Jira.Visibility?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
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
        ) {
            self.author = author
            self.body = body
            self.created = created
            self.id = id
            self.jsdAuthorCanSeeRequest = jsdAuthorCanSeeRequest
            self.jsdPublic = jsdPublic
            self.properties = properties
            self.renderedBody = renderedBody
            self.`self` = _self
            self.updateAuthor = updateAuthor
            self.updated = updated
            self.visibility = visibility
            self.additional = additional
        }
    }
}
