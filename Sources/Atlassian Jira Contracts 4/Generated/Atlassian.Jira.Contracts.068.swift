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
    public struct Capabilities: Capabilities.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts4.Workflows.Capabilities.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowCapabilities
        }
    }
}

extension AtlassianJiraContracts4.Workflows.Capabilities: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflows.Capabilities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflows/capabilities"
        HTTP.Query.form(AtlassianJiraContracts4.Workflows.Capabilities.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflows.Capabilities {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflows.Capabilities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("workflowId")
        public var workflowId: String?
        @Named("projectId")
        public var projectId: String?
        @Named("issueTypeId")
        public var issueTypeId: String?

        public init(workflowId: String? = nil, projectId: String? = nil, issueTypeId: String? = nil) {
            self.workflowId = workflowId
            self.projectId = projectId
            self.issueTypeId = issueTypeId
        }
    }
}
