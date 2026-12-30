public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Filter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permission: Permission.Interface, Sendable {
        public protocol Interface {
            func list(id: Int64) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.SharePermission]
            func add(id: Int64, _ request: AtlassianJiraContracts2.Filter.Permission.Request.Add) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.SharePermission]
            func get(id: Int64, permissionId: Int64) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SharePermission
            func delete(id: Int64, permissionId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Filter.Permission: HTTP.Interface {}

extension AtlassianJiraContracts2.Filter.Permission.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/filter"
        \.id
        "permission"
    }
}

extension AtlassianJiraContracts2.Filter.Permission.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/filter"
        \.id
        "permission"
        HTTP.Body.json(AtlassianJiraContracts2.Filter.Permission.Request.Add.self)
    }
}

extension AtlassianJiraContracts2.Filter.Permission.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/filter"
        \.id
        "permission"
        \.permissionId
    }
}

extension AtlassianJiraContracts2.Filter.Permission.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/filter"
        \.id
        "permission"
        \.permissionId
    }
}

extension AtlassianJiraContracts2.Filter.Permission {
    public enum Request {}
}

extension AtlassianJiraContracts2.Filter.Permission.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var type: AtlassianJiraContracts2.Filter.Permission.Request.Add.TypeValue
        @Named("accountId")
        public var accountId: String?
        @Named("groupId")
        public var groupId: String?
        public var groupname: String?
        @Named("projectId")
        public var projectId: String?
        @Named("projectRoleId")
        public var projectRoleId: String?
        public var rights: Int32?

        public init(
            type: AtlassianJiraContracts2.Filter.Permission.Request.Add.TypeValue,
            accountId: String? = nil,
            groupId: String? = nil,
            groupname: String? = nil,
            projectId: String? = nil,
            projectRoleId: String? = nil,
            rights: Int32? = nil
        ) {
            self.type = type
            self.accountId = accountId
            self.groupId = groupId
            self.groupname = groupname
            self.projectId = projectId
            self.projectRoleId = projectRoleId
            self.rights = rights
        }
    }
}

extension AtlassianJiraContracts2.Filter.Permission.Request.Add.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "project": .project
            case "group": .group
            case "projectRole": .projectRole
            case "global": .global
            case "authenticated": .authenticated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .project: "project"
        case .group: "group"
        case .projectRole: "projectRole"
        case .global: "global"
        case .authenticated: "authenticated"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts2.Filter.Permission.Request.Add {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case project
        case group
        case projectRole
        case global
        case authenticated
        case other(String)
    }
}
