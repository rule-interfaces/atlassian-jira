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
import JSON

extension AtlassianJiraContracts4.Statuses {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts4.Statuses.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfStatuses
        }
    }
}

extension AtlassianJiraContracts4.Statuses.Search: HTTP.Interface {}

extension AtlassianJiraContracts4.Statuses.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/statuses/search"
        HTTP.Query.form(AtlassianJiraContracts4.Statuses.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts4.Statuses.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Statuses.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("searchString")
        public var searchString: String?
        @Named("statusCategory")
        public var statusCategory: String?
        @Named("includeGlobalStatuses")
        public var includeGlobalStatuses: Bool?

        public init(projectId: String? = nil, startAt: Int64? = nil, maxResults: Int32? = nil, searchString: String? = nil, statusCategory: String? = nil, includeGlobalStatuses: Bool? = nil) {
            self.projectId = projectId
            self.startAt = startAt
            self.maxResults = maxResults
            self.searchString = searchString
            self.statusCategory = statusCategory
            self.includeGlobalStatuses = includeGlobalStatuses
        }
    }
}
