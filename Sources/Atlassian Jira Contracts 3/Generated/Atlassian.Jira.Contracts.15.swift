public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts3.Permissionscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permission: Permission.Interface, Sendable {
        public protocol Interface {
            func list(schemeId: Int64, _ query: AtlassianJiraContracts3.Permissionscheme.Permission.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionGrants
            func create(
                schemeId: Int64,
                _ query: AtlassianJiraContracts3.Permissionscheme.Permission.Request.CreateQuery,
                _ request: AtlassianJiraContracts3.Permissionscheme.Permission.Request.Create
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionGrant
            func get(
                schemeId: Int64,
                permissionId: Int64,
                _ query: AtlassianJiraContracts3.Permissionscheme.Permission.Request.GetQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionGrant
            func delete(schemeId: Int64, permissionId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Permission: HTTP.Interface {}

extension AtlassianJiraContracts3.Permissionscheme.Permission.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/permissionscheme"
        \.schemeId
        "permission"
        HTTP.Query.form(AtlassianJiraContracts3.Permissionscheme.Permission.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Permission.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/permissionscheme"
        \.schemeId
        "permission"
        HTTP.Query.form(AtlassianJiraContracts3.Permissionscheme.Permission.Request.CreateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts3.Permissionscheme.Permission.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Permission.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/permissionscheme"
        \.schemeId
        "permission"
        \.permissionId
        HTTP.Query.form(AtlassianJiraContracts3.Permissionscheme.Permission.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Permission.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/permissionscheme"
        \.schemeId
        "permission"
        \.permissionId
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Permission {
    public enum Request {}
}

extension AtlassianJiraContracts3.Permissionscheme.Permission.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Permission.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Permission.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var holder: Atlassian.Jira.PermissionHolder?
        public var id: Int64?
        public var permission: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            holder: Atlassian.Jira.PermissionHolder? = nil,
            id: Int64? = nil,
            permission: String? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.holder = holder
            self.id = id
            self.permission = permission
            self.`self` = _self
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Permission.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}
