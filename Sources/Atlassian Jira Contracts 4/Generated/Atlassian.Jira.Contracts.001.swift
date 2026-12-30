public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Screenscheme: Screenscheme.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.Screenscheme.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenSchemePage
            func create(_ request: AtlassianJiraContracts4.Screenscheme.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenSchemeId
            func update(screenSchemeId: String, _ request: AtlassianJiraContracts4.Screenscheme.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(screenSchemeId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Screenscheme: HTTP.Interface {}

extension AtlassianJiraContracts4.Screenscheme.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/screenscheme"
        HTTP.Query.form(AtlassianJiraContracts4.Screenscheme.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.Screenscheme.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/screenscheme"
        HTTP.Body.json(AtlassianJiraContracts4.Screenscheme.Request.Create.self)
    }
}

extension AtlassianJiraContracts4.Screenscheme.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/screenscheme"
        \.screenSchemeId
        HTTP.Body.json(AtlassianJiraContracts4.Screenscheme.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Screenscheme.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/screenscheme"
        \.screenSchemeId
    }
}

extension AtlassianJiraContracts4.Screenscheme {
    public enum Request {}
}

extension AtlassianJiraContracts4.Screenscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var id: [Int64]?
        public var expand: String?
        @Named("queryString")
        public var queryString: String?
        @Named("orderBy")
        public var orderBy: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, id: [Int64]? = nil, expand: String? = nil, queryString: String? = nil, orderBy: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.expand = expand
            self.queryString = queryString
            self.orderBy = orderBy
        }
    }
}

extension AtlassianJiraContracts4.Screenscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var screens: Atlassian.Jira.ScreenTypes
        public var description: String?

        public init(name: String, screens: Atlassian.Jira.ScreenTypes, description: String? = nil) {
            self.name = name
            self.screens = screens
            self.description = description
        }
    }
}

extension AtlassianJiraContracts4.Screenscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var screens: Atlassian.Jira.UpdateScreenTypes?

        public init(description: String? = nil, name: String? = nil, screens: Atlassian.Jira.UpdateScreenTypes? = nil) {
            self.description = description
            self.name = name
            self.screens = screens
        }
    }
}
