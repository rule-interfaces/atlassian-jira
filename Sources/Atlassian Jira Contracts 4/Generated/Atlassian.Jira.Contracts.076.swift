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
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            var validation: AtlassianJiraContracts4.Workflows.Update.Validation { get }
            func callAsFunction(_ request: AtlassianJiraContracts4.Workflows.Update.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowUpdateResponse
        }
    }
}

extension AtlassianJiraContracts4.Workflows.Update: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflows.Update.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflows/update"
        HTTP.Body.json(AtlassianJiraContracts4.Workflows.Update.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Workflows.Update {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflows.Update.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var statuses: [Atlassian.Jira.WorkflowStatusUpdate]?
        public var workflows: [Atlassian.Jira.WorkflowUpdate]?

        public init(statuses: [Atlassian.Jira.WorkflowStatusUpdate]? = nil, workflows: [Atlassian.Jira.WorkflowUpdate]? = nil) {
            self.statuses = statuses
            self.workflows = workflows
        }
    }
}
