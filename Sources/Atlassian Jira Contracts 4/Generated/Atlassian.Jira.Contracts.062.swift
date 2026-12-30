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

extension AtlassianJiraContracts4.Workflow {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts4.Workflow.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowPage
        }
    }
}

extension AtlassianJiraContracts4.Workflow.Search: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflow.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflow/search"
        HTTP.Query.form(AtlassianJiraContracts4.Workflow.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflow.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflow.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("workflowName")
        public var workflowName: [String]?
        public var expand: String?
        @Named("queryString")
        public var queryString: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("isActive")
        public var isActive: Bool?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, workflowName: [String]? = nil, expand: String? = nil, queryString: String? = nil, orderBy: String? = nil, isActive: Bool? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.workflowName = workflowName
            self.expand = expand
            self.queryString = queryString
            self.orderBy = orderBy
            self.isActive = isActive
        }
    }
}
