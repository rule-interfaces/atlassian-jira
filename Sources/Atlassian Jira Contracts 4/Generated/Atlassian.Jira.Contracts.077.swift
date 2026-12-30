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

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            var capabilities: AtlassianJiraContracts4.Workflows.Capabilities { get }
            var copy: AtlassianJiraContracts4.Workflows.Copy { get }
            var create: AtlassianJiraContracts4.Workflows.Create { get }
            var defaultEditor: AtlassianJiraContracts4.Workflows.DefaultEditor { get }
            var preview: AtlassianJiraContracts4.Workflows.Preview { get }
            var search: AtlassianJiraContracts4.Workflows.Search { get }
            var update: AtlassianJiraContracts4.Workflows.Update { get }
            func read(_ request: AtlassianJiraContracts4.Workflows.Request.Read) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowReadResponse
        }
    }
}

extension AtlassianJiraContracts4.Workflows: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflows.Read: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflows"
        HTTP.Body.json(AtlassianJiraContracts4.Workflows.Request.Read.self)
    }
}

extension AtlassianJiraContracts4.Workflows {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Read: Hashable, Sendable, JSON.Coded {
        @Named("projectAndIssueTypes")
        public var projectAndIssueTypes: [Atlassian.Jira.ProjectAndIssueTypePair]?
        @Named("workflowIds")
        public var workflowIds: [String]?
        @Named("workflowNames")
        public var workflowNames: [String]?

        public init(projectAndIssueTypes: [Atlassian.Jira.ProjectAndIssueTypePair]? = nil, workflowIds: [String]? = nil, workflowNames: [String]? = nil) {
            self.projectAndIssueTypes = projectAndIssueTypes
            self.workflowIds = workflowIds
            self.workflowNames = workflowNames
        }
    }
}
