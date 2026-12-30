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

extension AtlassianJiraContracts4.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts4.Workflows.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowSearchResponse
        }
    }
}

extension AtlassianJiraContracts4.Workflows.Search: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflows.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflows/search"
        HTTP.Query.form(AtlassianJiraContracts4.Workflows.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflows.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflows.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var expand: String?
        @Named("queryString")
        public var queryString: String?
        @Named("orderBy")
        public var orderBy: String?
        public var scope: String?
        @Named("isActive")
        public var isActive: Bool?
        @Named("projectId")
        public var projectId: Int64?

        public init(
            startAt: Int64? = nil,
            maxResults: Int32? = nil,
            expand: String? = nil,
            queryString: String? = nil,
            orderBy: String? = nil,
            scope: String? = nil,
            isActive: Bool? = nil,
            projectId: Int64? = nil
        ) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.expand = expand
            self.queryString = queryString
            self.orderBy = orderBy
            self.scope = scope
            self.isActive = isActive
            self.projectId = projectId
        }
    }
}
