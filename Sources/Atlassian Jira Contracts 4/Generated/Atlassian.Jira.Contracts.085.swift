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

extension AtlassianJiraContracts4.Workflowscheme.Draft {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get(workflowSchemeId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DefaultWorkflow
            func update(workflowSchemeId: String, _ request: AtlassianJiraContracts4.Workflowscheme.Draft.Default.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func delete(workflowSchemeId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Default: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft/default"
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Default.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft/default"
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Draft.Default.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Default.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft/default"
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Default {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Default.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var workflow: String
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?

        public init(workflow: String, updateDraftIfNeeded: Bool? = nil) {
            self.workflow = workflow
            self.updateDraftIfNeeded = updateDraftIfNeeded
        }
    }
}
