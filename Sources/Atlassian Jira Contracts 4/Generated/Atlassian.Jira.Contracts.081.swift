public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflowscheme.Update {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mappings: Mappings.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts4.Workflowscheme.Update.Mappings.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowSchemeUpdateRequiredMappingsResponse
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Update.Mappings: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Update.Mappings.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflowscheme/update/mappings"
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Update.Mappings.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Update.Mappings {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflowscheme.Update.Mappings.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("workflowsForIssueTypes")
        public var workflowsForIssueTypes: [Atlassian.Jira.WorkflowSchemeAssociation]
        @Named("defaultWorkflowId")
        public var defaultWorkflowId: String?

        public init(id: String, workflowsForIssueTypes: [Atlassian.Jira.WorkflowSchemeAssociation], defaultWorkflowId: String? = nil) {
            self.id = id
            self.workflowsForIssueTypes = workflowsForIssueTypes
            self.defaultWorkflowId = defaultWorkflowId
        }
    }
}
