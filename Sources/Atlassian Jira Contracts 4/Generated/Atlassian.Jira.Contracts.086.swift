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
    public struct Issuetype: Issuetype.Interface, Sendable {
        public protocol Interface {
            func get(workflowSchemeId: String, issueType: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeWorkflowMapping
            func set(
                workflowSchemeId: String,
                issueType: String,
                _ request: AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Request.Set
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func delete(workflowSchemeId: String, issueType: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft/issuetype"
        \.issueType
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft/issuetype"
        \.issueType
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Request.Set.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft/issuetype"
        \.issueType
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Request {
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
