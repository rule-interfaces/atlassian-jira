public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func permitted(_ request: AtlassianJiraContracts3.Permissions.Project.Request.Permitted) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermittedProjects
        }
    }
}

extension AtlassianJiraContracts3.Permissions.Project: HTTP.Interface {}

extension AtlassianJiraContracts3.Permissions.Project.Permitted: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/permissions/project"
        HTTP.Body.json(AtlassianJiraContracts3.Permissions.Project.Request.Permitted.self)
    }
}

extension AtlassianJiraContracts3.Permissions.Project {
    public enum Request {}
}

extension AtlassianJiraContracts3.Permissions.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permitted: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]

        public init(permissions: [String]) {
            self.permissions = permissions
        }
    }
}
