public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jql: Jql.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts4.Search.Jql.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SearchAndReconcileResults
            func post(_ request: AtlassianJiraContracts4.Search.Jql.RequestValues.Post) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SearchAndReconcileResults
        }
    }
}

extension AtlassianJiraContracts4.Search.Jql: HTTP.Interface {}

extension AtlassianJiraContracts4.Search.Jql.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/search/jql"
        HTTP.Query.form(AtlassianJiraContracts4.Search.Jql.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts4.Search.Jql.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/search/jql"
        HTTP.Body.json(AtlassianJiraContracts4.Search.Jql.RequestValues.Post.self)
    }
}

extension AtlassianJiraContracts4.Search.Jql {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Search.Jql.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var jql: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("maxResults")
        public var maxResults: Int32?
        public var fields: [String]?
        public var expand: String?
        public var properties: [String]?
        @Named("fieldsByKeys")
        public var fieldsByKeys: Bool?
        @Named("failFast")
        public var failFast: Bool?
        @Named("reconcileIssues")
        public var reconcileIssues: [Int64]?
        @Named("includeArchivedProjects")
        public var includeArchivedProjects: Bool?

        public init(
            jql: String? = nil,
            nextPageToken: String? = nil,
            maxResults: Int32? = nil,
            fields: [String]? = nil,
            expand: String? = nil,
            properties: [String]? = nil,
            fieldsByKeys: Bool? = nil,
            failFast: Bool? = nil,
            reconcileIssues: [Int64]? = nil,
            includeArchivedProjects: Bool? = nil
        ) {
            self.jql = jql
            self.nextPageToken = nextPageToken
            self.maxResults = maxResults
            self.fields = fields
            self.expand = expand
            self.properties = properties
            self.fieldsByKeys = fieldsByKeys
            self.failFast = failFast
            self.reconcileIssues = reconcileIssues
            self.includeArchivedProjects = includeArchivedProjects
        }
    }
}

extension AtlassianJiraContracts4.Search.Jql.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var expand: String?
        public var fields: [String]?
        @Named("fieldsByKeys")
        public var fieldsByKeys: Bool?
        @Named("includeArchivedProjects")
        public var includeArchivedProjects: Bool?
        public var jql: String?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var properties: [String]?
        @Named("reconcileIssues")
        public var reconcileIssues: [Int64]?

        public init(
            expand: String? = nil,
            fields: [String]? = nil,
            fieldsByKeys: Bool? = nil,
            includeArchivedProjects: Bool? = nil,
            jql: String? = nil,
            maxResults: Int32? = nil,
            nextPageToken: String? = nil,
            properties: [String]? = nil,
            reconcileIssues: [Int64]? = nil
        ) {
            self.expand = expand
            self.fields = fields
            self.fieldsByKeys = fieldsByKeys
            self.includeArchivedProjects = includeArchivedProjects
            self.jql = jql
            self.maxResults = maxResults
            self.nextPageToken = nextPageToken
            self.properties = properties
            self.reconcileIssues = reconcileIssues
        }
    }
}
