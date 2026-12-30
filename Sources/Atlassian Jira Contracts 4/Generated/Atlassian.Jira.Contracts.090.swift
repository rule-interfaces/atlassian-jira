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
    public struct Issuetype: Issuetype.Interface, Sendable {
        public protocol Interface {
            func get(
                workflowSchemeId: String,
                issueType: String,
                _ query: AtlassianJiraContracts4.Workflowscheme.Issuetype.Request.GetQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeWorkflowMapping
            func set(
                workflowSchemeId: String,
                issueType: String,
                _ request: AtlassianJiraContracts4.Workflowscheme.Issuetype.Request.Set
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func delete(
                workflowSchemeId: String,
                issueType: String,
                _ query: AtlassianJiraContracts4.Workflowscheme.Issuetype.Request.DeleteQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Issuetype: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Issuetype.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "issuetype"
        \.issueType
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Issuetype.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Issuetype.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "issuetype"
        \.issueType
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Issuetype.Request.Set.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Issuetype.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "issuetype"
        \.issueType
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Issuetype.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Issuetype {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflowscheme.Issuetype.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("returnDraftIfExists")
        public var returnDraftIfExists: Bool?

        public init(returnDraftIfExists: Bool? = nil) {
            self.returnDraftIfExists = returnDraftIfExists
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Issuetype.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("issueType")
        public var issueType: String?
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?
        public var workflow: String?

        public init(issueType: String? = nil, updateDraftIfNeeded: Bool? = nil, workflow: String? = nil) {
            self.issueType = issueType
            self.updateDraftIfNeeded = updateDraftIfNeeded
            self.workflow = workflow
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Issuetype.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?

        public init(updateDraftIfNeeded: Bool? = nil) {
            self.updateDraftIfNeeded = updateDraftIfNeeded
        }
    }
}
