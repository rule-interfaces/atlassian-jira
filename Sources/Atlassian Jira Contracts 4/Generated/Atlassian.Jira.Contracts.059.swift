public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflow.Rule.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts4.Workflow.Rule.Config.Delete.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowTransitionRulesUpdateErrors
        }
    }
}

extension AtlassianJiraContracts4.Workflow.Rule.Config.Delete: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflow.Rule.Config.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/workflow/rule/config/delete"
        HTTP.Body.json(AtlassianJiraContracts4.Workflow.Rule.Config.Delete.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Workflow.Rule.Config.Delete {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflow.Rule.Config.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var workflows: [Atlassian.Jira.WorkflowTransitionRulesDetails]

        public init(workflows: [Atlassian.Jira.WorkflowTransitionRulesDetails]) {
            self.workflows = workflows
        }
    }
}
