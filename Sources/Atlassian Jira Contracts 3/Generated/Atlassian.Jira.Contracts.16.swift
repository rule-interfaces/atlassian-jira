public import Atlassian_Jira_Types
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

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissionscheme: Permissionscheme.Interface, Sendable {
        public protocol Interface {
            var permission: AtlassianJiraContracts3.Permissionscheme.Permission { get }
            func list(_ query: AtlassianJiraContracts3.Permissionscheme.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionSchemes
            func create(
                _ query: AtlassianJiraContracts3.Permissionscheme.Request.CreateQuery,
                _ request: AtlassianJiraContracts3.Permissionscheme.Request.Create
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme
            func get(schemeId: Int64, _ query: AtlassianJiraContracts3.Permissionscheme.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme
            func update(
                schemeId: Int64,
                _ query: AtlassianJiraContracts3.Permissionscheme.Request.UpdateQuery,
                _ request: AtlassianJiraContracts3.Permissionscheme.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme
            func delete(schemeId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme: HTTP.Interface {}

extension AtlassianJiraContracts3.Permissionscheme.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/permissionscheme"
        HTTP.Query.form(AtlassianJiraContracts3.Permissionscheme.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/permissionscheme"
        HTTP.Query.form(AtlassianJiraContracts3.Permissionscheme.Request.CreateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts3.Permissionscheme.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/permissionscheme"
        \.schemeId
        HTTP.Query.form(AtlassianJiraContracts3.Permissionscheme.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/permissionscheme"
        \.schemeId
        HTTP.Query.form(AtlassianJiraContracts3.Permissionscheme.Request.UpdateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts3.Permissionscheme.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/permissionscheme"
        \.schemeId
    }
}

extension AtlassianJiraContracts3.Permissionscheme {
    public enum Request {}
}

extension AtlassianJiraContracts3.Permissionscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var expand: String?
        public var id: Int64?
        public var permissions: [Atlassian.Jira.PermissionGrant]?
        public var scope: Atlassian.Jira.Scope?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            name: String,
            description: String? = nil,
            expand: String? = nil,
            id: Int64? = nil,
            permissions: [Atlassian.Jira.PermissionGrant]? = nil,
            scope: Atlassian.Jira.Scope? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.name = name
            self.description = description
            self.expand = expand
            self.id = id
            self.permissions = permissions
            self.scope = scope
            self.`self` = _self
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Permissionscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var expand: String?
        public var id: Int64?
        public var permissions: [Atlassian.Jira.PermissionGrant]?
        public var scope: Atlassian.Jira.Scope?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            name: String,
            description: String? = nil,
            expand: String? = nil,
            id: Int64? = nil,
            permissions: [Atlassian.Jira.PermissionGrant]? = nil,
            scope: Atlassian.Jira.Scope? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.name = name
            self.description = description
            self.expand = expand
            self.id = id
            self.permissions = permissions
            self.scope = scope
            self.`self` = _self
            self.additional = additional
        }
    }
}
