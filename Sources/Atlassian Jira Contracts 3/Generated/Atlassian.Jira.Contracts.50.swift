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

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Role: Role.Interface, Sendable {
        public protocol Interface {
            func get(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]
            func get(
                projectIdOrKey: String,
                id: Int64,
                _ query: AtlassianJiraContracts3.Project.Role.Request.GetProjectIdOrKeyIdQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
            func add(projectIdOrKey: String, id: Int64, _ request: AtlassianJiraContracts3.Project.Role.Request.Add) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
            func set(projectIdOrKey: String, id: Int64, _ request: AtlassianJiraContracts3.Project.Role.Request.Set) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
            func delete(projectIdOrKey: String, id: Int64, _ query: AtlassianJiraContracts3.Project.Role.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Project.Role: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Role.GetProjectIdOrKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "role"
    }
}

extension AtlassianJiraContracts3.Project.Role.GetProjectIdOrKeyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}/accessible")
        "rest/api/3/project"
        \.projectIdOrKey
        "role"
        \.id
        HTTP.Query.form(AtlassianJiraContracts3.Project.Role.Request.GetProjectIdOrKeyIdQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Role.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/project"
        \.projectIdOrKey
        "role"
        \.id
        HTTP.Body.json(AtlassianJiraContracts3.Project.Role.Request.Add.self)
    }
}

extension AtlassianJiraContracts3.Project.Role.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/project"
        \.projectIdOrKey
        "role"
        \.id
        HTTP.Body.json(AtlassianJiraContracts3.Project.Role.Request.Set.self)
    }
}

extension AtlassianJiraContracts3.Project.Role.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/project"
        \.projectIdOrKey
        "role"
        \.id
        HTTP.Query.form(AtlassianJiraContracts3.Project.Role.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Role {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetProjectIdOrKeyIdQuery: Hashable, Sendable, Form.Coded {
        @Named("excludeInactiveUsers")
        public var excludeInactiveUsers: Bool?

        public init(excludeInactiveUsers: Bool? = nil) {
            self.excludeInactiveUsers = excludeInactiveUsers
        }
    }
}

extension AtlassianJiraContracts3.Project.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var group: [String]?
        @Named("groupId")
        public var groupId: [String]?
        public var user: [String]?

        public init(group: [String]? = nil, groupId: [String]? = nil, user: [String]? = nil) {
            self.group = group
            self.groupId = groupId
            self.user = user
        }
    }
}

extension AtlassianJiraContracts3.Project.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("categorisedActors")
        public var categorisedActors: [String: [String]]?
        public var id: Int64?

        public init(categorisedActors: [String: [String]]? = nil, id: Int64? = nil) {
            self.categorisedActors = categorisedActors
            self.id = id
        }
    }
}

extension AtlassianJiraContracts3.Project.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var user: String?
        public var group: String?
        @Named("groupId")
        public var groupId: String?

        public init(user: String? = nil, group: String? = nil, groupId: String? = nil) {
            self.user = user
            self.group = group
            self.groupId = groupId
        }
    }
}
