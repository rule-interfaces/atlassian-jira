public import Atlassian_Jira_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflowscheme: Workflowscheme.Interface, Sendable {
        public protocol Interface {
            var project: AtlassianJiraContracts4.Workflowscheme.Project { get }
            var read: AtlassianJiraContracts4.Workflowscheme.Read { get }
            var update: AtlassianJiraContracts4.Workflowscheme.Update { get }
            var projectUsages: AtlassianJiraContracts4.Workflowscheme.ProjectUsages { get }
            var `default`: AtlassianJiraContracts4.Workflowscheme.Default { get }
            var draft: AtlassianJiraContracts4.Workflowscheme.Draft { get }
            var issuetype: AtlassianJiraContracts4.Workflowscheme.Issuetype { get }
            var workflow: AtlassianJiraContracts4.Workflowscheme.Workflow { get }
            func list(_ query: AtlassianJiraContracts4.Workflowscheme.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowSchemePage
            func create(_ request: AtlassianJiraContracts4.Workflowscheme.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func get(workflowSchemeId: String, _ query: AtlassianJiraContracts4.Workflowscheme.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func replace(workflowSchemeId: String, _ request: AtlassianJiraContracts4.Workflowscheme.Request.Replace) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
            func delete(workflowSchemeId: String) async throws(Atlassian.Jira.Failure)
            func createDraft(workflowSchemeId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowScheme
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflowscheme"
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflowscheme"
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Request.Create.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/workflowscheme/project")
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/workflowscheme/project")
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Request.Replace.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
    }
}

extension AtlassianJiraContracts4.Workflowscheme.CreateDraft: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "createdraft"
    }
}

extension AtlassianJiraContracts4.Workflowscheme {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflowscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension AtlassianJiraContracts4.Workflowscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("returnDraftIfExists")
        public var returnDraftIfExists: Bool?

        public init(returnDraftIfExists: Bool? = nil) {
            self.returnDraftIfExists = returnDraftIfExists
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
