public import Atlassian_Jira_Types
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts4.Workflowscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Draft: Draft.Interface, Sendable {
        public protocol Interface {
            var `default`: AtlassianJiraContracts4.Workflowscheme.Draft.Default { get }
            var issuetype: AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype { get }
            var publish: AtlassianJiraContracts4.Workflowscheme.Draft.Publish { get }
            var workflow: AtlassianJiraContracts4.Workflowscheme.Draft.Workflow { get }
            func get(workflowSchemeId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func update(workflowSchemeId: String, _ request: AtlassianJiraContracts4.Workflowscheme.Draft.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func delete(workflowSchemeId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft"
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft"
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Draft.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft"
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("defaultWorkflow")
        public var defaultWorkflow: String?
        public var description: String?
        public var draft: Bool?
        public var id: Int64?
        @Named("issueTypeMappings")
        public var issueTypeMappings: [String: String]?
        @Named("issueTypes")
        public var issueTypes: [String: Atlassian.Jira.IssueTypeDetails]?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedUser")
        public var lastModifiedUser: Atlassian.Jira.User?
        public var name: String?
        @Named("originalDefaultWorkflow")
        public var originalDefaultWorkflow: String?
        @Named("originalIssueTypeMappings")
        public var originalIssueTypeMappings: [String: String]?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?

        public init(
            defaultWorkflow: String? = nil,
            description: String? = nil,
            draft: Bool? = nil,
            id: Int64? = nil,
            issueTypeMappings: [String: String]? = nil,
            issueTypes: [String: Atlassian.Jira.IssueTypeDetails]? = nil,
            lastModified: String? = nil,
            lastModifiedUser: Atlassian.Jira.User? = nil,
            name: String? = nil,
            originalDefaultWorkflow: String? = nil,
            originalIssueTypeMappings: [String: String]? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            updateDraftIfNeeded: Bool? = nil
        ) {
            self.defaultWorkflow = defaultWorkflow
            self.description = description
            self.draft = draft
            self.id = id
            self.issueTypeMappings = issueTypeMappings
            self.issueTypes = issueTypes
            self.lastModified = lastModified
            self.lastModifiedUser = lastModifiedUser
            self.name = name
            self.originalDefaultWorkflow = originalDefaultWorkflow
            self.originalIssueTypeMappings = originalIssueTypeMappings
            self.`self` = _self
            self.updateDraftIfNeeded = updateDraftIfNeeded
        }
    }
}
