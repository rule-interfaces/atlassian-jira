public import Atlassian_Jira_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissionscheme: Permissionscheme.Interface, Sendable {
        public protocol Interface {
            func get(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Project.Permissionscheme.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme
            func set(
                projectIdOrKey: String,
                _ query: AtlassianJiraContracts3.Project.Permissionscheme.Request.SetQuery,
                _ request: AtlassianJiraContracts3.Project.Permissionscheme.Request.Set
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme
        }
    }
}

extension AtlassianJiraContracts3.Project.Permissionscheme: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Permissionscheme.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "permissionscheme"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Permissionscheme.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Permissionscheme.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/project"
        \.projectIdOrKey
        "permissionscheme"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Permissionscheme.Request.SetQuery.self)
        HTTP.Body.json(AtlassianJiraContracts3.Project.Permissionscheme.Request.Set.self)
    }
}

extension AtlassianJiraContracts3.Project.Permissionscheme {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Permissionscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Project.Permissionscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Project.Permissionscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var id: Int64

        public init(id: Int64) {
            self.id = id
        }
    }
}
