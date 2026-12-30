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

extension AtlassianJiraContracts4.Workflow.History {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: AtlassianJiraContracts4.Workflow.History.List.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts4.Workflow.History.List.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowHistoryListResponse
        }
    }
}

extension AtlassianJiraContracts4.Workflow.History.List: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflow.History.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflow/history/list"
        HTTP.Query.form(AtlassianJiraContracts4.Workflow.History.List.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts4.Workflow.History.List.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Workflow.History.List {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflow.History.List.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts4.Workflow.History.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("workflowId")
        public var workflowId: String?

        public init(workflowId: String? = nil) {
            self.workflowId = workflowId
        }
    }
}
