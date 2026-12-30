public import Atlassian_Jira_Types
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
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            var `switch`: AtlassianJiraContracts4.Workflowscheme.Project.Switch { get }
            func list(_ query: AtlassianJiraContracts4.Workflowscheme.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContainerOfWorkflowSchemeAssociations
            func set(_ request: AtlassianJiraContracts4.Workflowscheme.Project.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Project: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflowscheme/project"
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Project.Request.ListQuery.self).minimum(1, "projectId") { $0.projectId.count }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Project.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/workflowscheme/project"
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Project.Request.Set.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Project {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflowscheme.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: [Int64]

        public init(projectId: [Int64]) {
            self.projectId = projectId
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("workflowSchemeId")
        public var workflowSchemeId: String?

        public init(projectId: String, workflowSchemeId: String? = nil) {
            self.projectId = projectId
            self.workflowSchemeId = workflowSchemeId
        }
    }
}
