public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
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

extension AtlassianJiraContracts3.Screens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tabs: Tabs.Interface, Sendable {
        public protocol Interface {
            var fields: AtlassianJiraContracts3.Screens.Tabs.Fields { get }
            var move: AtlassianJiraContracts3.Screens.Tabs.Move { get }
            func get(_ query: AtlassianJiraContracts3.Screens.Tabs.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> JSON
            func list(screenId: Int64, _ query: AtlassianJiraContracts3.Screens.Tabs.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ScreenableTab]
            func add(screenId: Int64, _ request: AtlassianJiraContracts3.Screens.Tabs.Request.Add) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenableTab
            func update(screenId: Int64, tabId: Int64, _ request: AtlassianJiraContracts3.Screens.Tabs.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenableTab
            func delete(screenId: Int64, tabId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs: HTTP.Interface {}

extension AtlassianJiraContracts3.Screens.Tabs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/screens/tabs"
        HTTP.Query.form(AtlassianJiraContracts3.Screens.Tabs.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/screens"
        \.screenId
        "tabs"
        HTTP.Query.form(AtlassianJiraContracts3.Screens.Tabs.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("rest/api/3/screens/addToDefault/{}")
        "rest/api/3/screens"
        \.screenId
        "tabs"
        HTTP.Body.json(AtlassianJiraContracts3.Screens.Tabs.Request.Add.self)
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/screens"
        \.screenId
        "tabs"
        \.tabId
        HTTP.Body.json(AtlassianJiraContracts3.Screens.Tabs.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/screens"
        \.screenId
        "tabs"
        \.tabId
    }
}

extension AtlassianJiraContracts3.Screens.Tabs {
    public enum Request {}
}

extension AtlassianJiraContracts3.Screens.Tabs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("screenId")
        public var screenId: [Int64]?
        @Named("tabId")
        public var tabId: [Int64]?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResult")
        public var maxResult: Int32?

        public init(screenId: [Int64]? = nil, tabId: [Int64]? = nil, startAt: Int64? = nil, maxResult: Int32? = nil) {
            self.screenId = screenId
            self.tabId = tabId
            self.startAt = startAt
            self.maxResult = maxResult
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectKey")
        public var projectKey: String?

        public init(projectKey: String? = nil) {
            self.projectKey = projectKey
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: Int64?

        public init(name: String, id: Int64? = nil) {
            self.name = name
            self.id = id
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: Int64?

        public init(name: String, id: Int64? = nil) {
            self.name = name
            self.id = id
        }
    }
}
