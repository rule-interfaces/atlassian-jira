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

extension AtlassianJiraContracts3.Role {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actors: Actors.Interface, Sendable {
        public protocol Interface {
            func get(id: Int64) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
            func add(id: Int64, _ request: AtlassianJiraContracts3.Role.Actors.Request.Add) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
            func delete(id: Int64, _ query: AtlassianJiraContracts3.Role.Actors.Request.DeleteQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
        }
    }
}

extension AtlassianJiraContracts3.Role.Actors: HTTP.Interface {}

extension AtlassianJiraContracts3.Role.Actors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/role"
        \.id
        "actors"
    }
}

extension AtlassianJiraContracts3.Role.Actors.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/role"
        \.id
        "actors"
        HTTP.Body.json(AtlassianJiraContracts3.Role.Actors.Request.Add.self)
    }
}

extension AtlassianJiraContracts3.Role.Actors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/role"
        \.id
        "actors"
        HTTP.Query.form(AtlassianJiraContracts3.Role.Actors.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts3.Role.Actors {
    public enum Request {}
}

extension AtlassianJiraContracts3.Role.Actors.Request {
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

extension AtlassianJiraContracts3.Role.Actors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var user: String?
        @Named("groupId")
        public var groupId: String?
        public var group: String?

        public init(user: String? = nil, groupId: String? = nil, group: String? = nil) {
            self.user = user
            self.groupId = groupId
            self.group = group
        }
    }
}
