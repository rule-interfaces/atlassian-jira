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
    public struct Issuetypescreenscheme: Issuetypescreenscheme.Interface, Sendable {
        public protocol Interface {
            var mapping: AtlassianJiraContracts2.Issuetypescreenscheme.Mapping { get }
            var project: AtlassianJiraContracts2.Issuetypescreenscheme.Project { get }
            func list(_ query: AtlassianJiraContracts2.Issuetypescreenscheme.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeScreenSchemePage
            func create(_ request: AtlassianJiraContracts2.Issuetypescreenscheme.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeScreenSchemeId
            func update(issueTypeScreenSchemeId: String, _ request: AtlassianJiraContracts2.Issuetypescreenscheme.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(issueTypeScreenSchemeId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetypescreenscheme.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetypescreenscheme"
        HTTP.Query.form(AtlassianJiraContracts2.Issuetypescreenscheme.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issuetypescreenscheme"
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescreenscheme.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/issuetypescreenscheme/project")
        "rest/api/3/issuetypescreenscheme"
        \.issueTypeScreenSchemeId
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescreenscheme.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issuetypescreenscheme"
        \.issueTypeScreenSchemeId
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var id: [Int64]?
        @Named("queryString")
        public var queryString: String?
        @Named("orderBy")
        public var orderBy: String?
        public var expand: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, id: [Int64]? = nil, queryString: String? = nil, orderBy: String? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.queryString = queryString
            self.orderBy = orderBy
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeMappings")
        public var issueTypeMappings: [Atlassian.Jira.IssueTypeScreenSchemeMapping]
        public var name: String
        public var description: String?

        public init(issueTypeMappings: [Atlassian.Jira.IssueTypeScreenSchemeMapping], name: String, description: String? = nil) {
            self.issueTypeMappings = issueTypeMappings
            self.name = name
            self.description = description
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}
