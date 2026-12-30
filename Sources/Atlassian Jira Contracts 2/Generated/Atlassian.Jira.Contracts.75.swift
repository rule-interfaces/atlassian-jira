public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuetypescheme: Issuetypescheme.Interface, Sendable {
        public protocol Interface {
            var mapping: AtlassianJiraContracts2.Issuetypescheme.Mapping { get }
            var project: AtlassianJiraContracts2.Issuetypescheme.Project { get }
            var issuetype: AtlassianJiraContracts2.Issuetypescheme.Issuetype { get }
            func list(_ query: AtlassianJiraContracts2.Issuetypescheme.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeSchemePage
            func create(_ request: AtlassianJiraContracts2.Issuetypescheme.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeSchemeID
            func update(issueTypeSchemeId: Int64, _ request: AtlassianJiraContracts2.Issuetypescheme.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(issueTypeSchemeId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetypescheme.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetypescheme"
        HTTP.Query.form(AtlassianJiraContracts2.Issuetypescheme.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issuetypescheme"
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescheme.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/issuetypescheme/project")
        "rest/api/3/issuetypescheme"
        \.issueTypeSchemeId
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescheme.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issuetypescheme"
        \.issueTypeSchemeId
    }
}

extension AtlassianJiraContracts2.Issuetypescheme {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetypescheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var id: [Int64]?
        @Named("orderBy")
        public var orderBy: String?
        public var expand: String?
        @Named("queryString")
        public var queryString: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, id: [Int64]? = nil, orderBy: String? = nil, expand: String? = nil, queryString: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.orderBy = orderBy
            self.expand = expand
            self.queryString = queryString
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeIds")
        public var issueTypeIds: [String]
        public var name: String
        @Named("defaultIssueTypeId")
        public var defaultIssueTypeId: String?
        public var description: String?

        public init(issueTypeIds: [String], name: String, defaultIssueTypeId: String? = nil, description: String? = nil) {
            self.issueTypeIds = issueTypeIds
            self.name = name
            self.defaultIssueTypeId = defaultIssueTypeId
            self.description = description
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("defaultIssueTypeId")
        public var defaultIssueTypeId: String?
        public var description: String?
        public var name: String?

        public init(defaultIssueTypeId: String? = nil, description: String? = nil, name: String? = nil) {
            self.defaultIssueTypeId = defaultIssueTypeId
            self.description = description
            self.name = name
        }
    }
}
