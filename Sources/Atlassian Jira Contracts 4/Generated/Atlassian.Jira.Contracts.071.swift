public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            var validation: AtlassianJiraContracts4.Workflows.Create.Validation { get }
            func callAsFunction(_ request: AtlassianJiraContracts4.Workflows.Create.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowCreateResponse
        }
    }
}

extension AtlassianJiraContracts4.Workflows.Create: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflows.Create.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflows/create"
        HTTP.Body.json(AtlassianJiraContracts4.Workflows.Create.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Workflows.Create {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflows.Create.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var scope: Atlassian.Jira.WorkflowScope?
        public var statuses: [Atlassian.Jira.WorkflowStatusUpdate]?
        public var workflows: [Atlassian.Jira.WorkflowCreate]?

        public init(scope: Atlassian.Jira.WorkflowScope? = nil, statuses: [Atlassian.Jira.WorkflowStatusUpdate]? = nil, workflows: [Atlassian.Jira.WorkflowCreate]? = nil) {
            self.scope = scope
            self.statuses = statuses
            self.workflows = workflows
        }
    }
}
