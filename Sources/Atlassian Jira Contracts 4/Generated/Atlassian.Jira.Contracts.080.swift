public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflowscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Read: Read.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts4.Workflowscheme.Read.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.WorkflowSchemeReadResponse]
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Read: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Read.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflowscheme/read"
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Read.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Read {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflowscheme.Read.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [String?]?
        @Named("workflowSchemeIds")
        public var workflowSchemeIds: [String?]?

        public init(projectIds: [String?]? = nil, workflowSchemeIds: [String?]? = nil) {
            self.projectIds = projectIds
            self.workflowSchemeIds = workflowSchemeIds
        }
    }
}
