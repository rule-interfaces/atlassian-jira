public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Jql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Autocompletedata: Autocompletedata.Interface, Sendable {
        public protocol Interface {
            var suggestions: AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions { get }
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JQLReferenceData
            func post(_ request: AtlassianJiraContracts2.Jql.Autocompletedata.Request.Post) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JQLReferenceData
        }
    }
}

extension AtlassianJiraContracts2.Jql.Autocompletedata: HTTP.Interface {}

extension AtlassianJiraContracts2.Jql.Autocompletedata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/jql/autocompletedata"
    }
}

extension AtlassianJiraContracts2.Jql.Autocompletedata.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/jql/autocompletedata"
        HTTP.Body.json(AtlassianJiraContracts2.Jql.Autocompletedata.Request.Post.self)
    }
}

extension AtlassianJiraContracts2.Jql.Autocompletedata {
    public enum Request {}
}

extension AtlassianJiraContracts2.Jql.Autocompletedata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        @Named("includeCollapsedFields")
        public var includeCollapsedFields: Bool?
        @Named("projectIds")
        public var projectIds: [Int64]?

        public init(includeCollapsedFields: Bool? = nil, projectIds: [Int64]? = nil) {
            self.includeCollapsedFields = includeCollapsedFields
            self.projectIds = projectIds
        }
    }
}
