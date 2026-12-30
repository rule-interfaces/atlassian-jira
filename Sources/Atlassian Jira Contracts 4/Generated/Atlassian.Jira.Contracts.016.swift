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
    public struct WorkflowUsages: WorkflowUsages.Interface, Sendable {
        public protocol Interface {
            func get(statusId: String, _ query: AtlassianJiraContracts4.Statuses.WorkflowUsages.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StatusWorkflowUsage
        }
    }
}

extension AtlassianJiraContracts4.Statuses.WorkflowUsages: HTTP.Interface {}

extension AtlassianJiraContracts4.Statuses.WorkflowUsages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/statuses"
        \.statusId
        "workflowUsages"
        HTTP.Query.form(AtlassianJiraContracts4.Statuses.WorkflowUsages.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.Statuses.WorkflowUsages {
    public enum Request {}
}

extension AtlassianJiraContracts4.Statuses.WorkflowUsages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(nextPageToken: String? = nil, maxResults: Int32? = nil) {
            self.nextPageToken = nextPageToken
            self.maxResults = maxResults
        }
    }
}
