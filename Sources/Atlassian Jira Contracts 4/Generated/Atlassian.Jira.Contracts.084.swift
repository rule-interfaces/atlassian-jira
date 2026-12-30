public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts4.Workflowscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get(workflowSchemeId: String, _ query: AtlassianJiraContracts4.Workflowscheme.Default.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DefaultWorkflow
            func update(workflowSchemeId: String, _ request: AtlassianJiraContracts4.Workflowscheme.Default.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func delete(workflowSchemeId: String, _ query: AtlassianJiraContracts4.Workflowscheme.Default.Request.DeleteQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Default: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "default"
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Default.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Default.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "default"
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Default.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Default.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "default"
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Default.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Default {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflowscheme.Default.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("returnDraftIfExists")
        public var returnDraftIfExists: Bool?

        public init(returnDraftIfExists: Bool? = nil) {
            self.returnDraftIfExists = returnDraftIfExists
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Default.Request {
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

extension AtlassianJiraContracts4.Workflowscheme.Default.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?

        public init(updateDraftIfNeeded: Bool? = nil) {
            self.updateDraftIfNeeded = updateDraftIfNeeded
        }
    }
}
