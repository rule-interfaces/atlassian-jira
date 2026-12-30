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

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Screens: Screens.Interface, Sendable {
        public protocol Interface {
            var addToDefault: AtlassianJiraContracts3.Screens.AddToDefault { get }
            var tabs: AtlassianJiraContracts3.Screens.Tabs { get }
            var availableFields: AtlassianJiraContracts3.Screens.AvailableFields { get }
            func list(_ query: AtlassianJiraContracts3.Screens.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenPage
            func create(_ request: AtlassianJiraContracts3.Screens.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Screen
            func update(screenId: Int64, _ request: AtlassianJiraContracts3.Screens.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Screen
            func delete(screenId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Screens: HTTP.Interface {}

extension AtlassianJiraContracts3.Screens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/screens"
        HTTP.Query.form(AtlassianJiraContracts3.Screens.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Screens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/screens"
        HTTP.Body.json(AtlassianJiraContracts3.Screens.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Screens.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/screens"
        \.screenId
        HTTP.Body.json(AtlassianJiraContracts3.Screens.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Screens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/screens"
        \.screenId
    }
}

extension AtlassianJiraContracts3.Screens {
    public enum Request {}
}

extension AtlassianJiraContracts3.Screens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var id: [Int64]?
        @Named("queryString")
        public var queryString: String?
        public var scope: [AtlassianJiraContracts3.Screens.Request.ListQuery.Scope]?
        @Named("orderBy")
        public var orderBy: String?

        public init(
            startAt: Int64? = nil,
            maxResults: Int32? = nil,
            id: [Int64]? = nil,
            queryString: String? = nil,
            scope: [AtlassianJiraContracts3.Screens.Request.ListQuery.Scope]? = nil,
            orderBy: String? = nil
        ) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.queryString = queryString
            self.scope = scope
            self.orderBy = orderBy
        }
    }
}

extension AtlassianJiraContracts3.Screens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension AtlassianJiraContracts3.Screens.Request {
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

extension AtlassianJiraContracts3.Screens.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts3.Screens.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case global = "GLOBAL"
        case template = "TEMPLATE"
        case project = "PROJECT"
    }
}
