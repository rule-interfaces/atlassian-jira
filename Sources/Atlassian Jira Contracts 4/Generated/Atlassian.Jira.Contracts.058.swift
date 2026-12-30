public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflow {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            var list: AtlassianJiraContracts4.Workflow.History.List { get }
            func read(_ request: AtlassianJiraContracts4.Workflow.History.Request.Read) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowHistoryReadResponse
        }
    }
}

extension AtlassianJiraContracts4.Workflow.History: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflow.History.Read: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflow/history"
        HTTP.Body.json(AtlassianJiraContracts4.Workflow.History.Request.Read.self)
    }
}

extension AtlassianJiraContracts4.Workflow.History {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflow.History.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Read: Hashable, Sendable, JSON.Coded {
        public var version: Int64?
        @Named("workflowId")
        public var workflowId: String?

        public init(version: Int64? = nil, workflowId: String? = nil) {
            self.version = version
            self.workflowId = workflowId
        }
    }
}
