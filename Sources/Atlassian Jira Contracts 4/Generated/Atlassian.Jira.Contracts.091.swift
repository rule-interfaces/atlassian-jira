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
    public struct Workflow: Workflow.Interface, Sendable {
        public protocol Interface {
            func get(
                workflowSchemeId: String,
                _ query: AtlassianJiraContracts4.Workflowscheme.Workflow.Request.GetQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypesWorkflowMapping
            func update(
                workflowSchemeId: String,
                _ query: AtlassianJiraContracts4.Workflowscheme.Workflow.Request.UpdateQuery,
                _ request: AtlassianJiraContracts4.Workflowscheme.Workflow.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func delete(workflowSchemeId: String, _ query: AtlassianJiraContracts4.Workflowscheme.Workflow.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Workflow: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Workflow.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "workflow"
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Workflow.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Workflow.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "workflow"
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Workflow.Request.UpdateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Workflow.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Workflow.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "workflow"
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Workflow.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Workflow {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflowscheme.Workflow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("workflowName")
        public var workflowName: String?
        @Named("returnDraftIfExists")
        public var returnDraftIfExists: Bool?

        public init(workflowName: String? = nil, returnDraftIfExists: Bool? = nil) {
            self.workflowName = workflowName
            self.returnDraftIfExists = returnDraftIfExists
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Workflow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("workflowName")
        public var workflowName: String

        public init(workflowName: String) {
            self.workflowName = workflowName
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Workflow.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("defaultMapping")
        public var defaultMapping: Bool?
        @Named("issueTypes")
        public var issueTypes: [String]?
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?
        public var workflow: String?

        public init(defaultMapping: Bool? = nil, issueTypes: [String]? = nil, updateDraftIfNeeded: Bool? = nil, workflow: String? = nil) {
            self.defaultMapping = defaultMapping
            self.issueTypes = issueTypes
            self.updateDraftIfNeeded = updateDraftIfNeeded
            self.workflow = workflow
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Workflow.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("workflowName")
        public var workflowName: String
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?

        public init(workflowName: String, updateDraftIfNeeded: Bool? = nil) {
            self.workflowName = workflowName
            self.updateDraftIfNeeded = updateDraftIfNeeded
        }
    }
}
