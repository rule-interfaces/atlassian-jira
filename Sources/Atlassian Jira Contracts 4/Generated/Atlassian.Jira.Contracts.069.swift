public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts4.Workflows.Copy.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowCreateResponse
        }
    }
}

extension AtlassianJiraContracts4.Workflows.Copy: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflows.Copy.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflows/copy"
        HTTP.Body.json(AtlassianJiraContracts4.Workflows.Copy.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Workflows.Copy {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflows.Copy.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("workflowId")
        public var workflowId: String
        @Named("workflowName")
        public var workflowName: String
        public var description: String?

        public init(workflowId: String, workflowName: String, description: String? = nil) {
            self.workflowId = workflowId
            self.workflowName = workflowName
            self.description = description
        }
    }
}
