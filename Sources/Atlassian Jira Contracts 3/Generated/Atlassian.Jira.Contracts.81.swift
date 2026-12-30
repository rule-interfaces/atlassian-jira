public import Atlassian_Jira_Types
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

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Role: Role.Interface, Sendable {
        public protocol Interface {
            var actors: AtlassianJiraContracts3.Role.Actors { get }
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectRole]
            func create(_ request: AtlassianJiraContracts3.Role.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
            func get(id: Int64) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
            func update(id: Int64, _ request: AtlassianJiraContracts3.Role.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
            func replace(id: Int64, _ request: AtlassianJiraContracts3.Role.Request.Replace) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectRole
            func delete(id: Int64, _ query: AtlassianJiraContracts3.Role.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Role: HTTP.Interface {}

extension AtlassianJiraContracts3.Role.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/role"
    }
}

extension AtlassianJiraContracts3.Role.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/role"
        HTTP.Body.json(AtlassianJiraContracts3.Role.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Role.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/role"
        \.id
    }
}

extension AtlassianJiraContracts3.Role.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/role"
        \.id
        HTTP.Body.json(AtlassianJiraContracts3.Role.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Role.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/role"
        \.id
        HTTP.Body.json(AtlassianJiraContracts3.Role.Request.Replace.self)
    }
}

extension AtlassianJiraContracts3.Role.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/role"
        \.id
        HTTP.Query.form(AtlassianJiraContracts3.Role.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts3.Role {
    public enum Request {}
}

extension AtlassianJiraContracts3.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}

extension AtlassianJiraContracts3.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}

extension AtlassianJiraContracts3.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}

extension AtlassianJiraContracts3.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var swap: Int64?

        public init(swap: Int64? = nil) {
            self.swap = swap
        }
    }
}
