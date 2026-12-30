public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflow: Workflow.Interface, Sendable {
        public protocol Interface {
            var history: AtlassianJiraContracts4.Workflow.History { get }
            var rule: AtlassianJiraContracts4.Workflow.Rule { get }
            var search: AtlassianJiraContracts4.Workflow.Search { get }
            var project: AtlassianJiraContracts4.Workflow.Project { get }
            var projectUsages: AtlassianJiraContracts4.Workflow.ProjectUsages { get }
            var workflowSchemes: AtlassianJiraContracts4.Workflow.WorkflowSchemes { get }
            func delete(workflowId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Workflow: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflow.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/workflow"
        \.workflowId
    }
}
