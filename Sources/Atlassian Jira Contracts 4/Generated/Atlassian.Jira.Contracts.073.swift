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
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts4.Workflows.Preview.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowPreviewResponse
        }
    }
}

extension AtlassianJiraContracts4.Workflows.Preview: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflows.Preview.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflows/preview"
        HTTP.Body.json(AtlassianJiraContracts4.Workflows.Preview.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Workflows.Preview {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflows.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("issueTypeIds")
        public var issueTypeIds: [String]?
        @Named("workflowIds")
        public var workflowIds: [String]?
        @Named("workflowNames")
        public var workflowNames: [String]?

        public init(projectId: String, issueTypeIds: [String]? = nil, workflowIds: [String]? = nil, workflowNames: [String]? = nil) {
            self.projectId = projectId
            self.issueTypeIds = issueTypeIds
            self.workflowIds = workflowIds
            self.workflowNames = workflowNames
        }
    }
}
