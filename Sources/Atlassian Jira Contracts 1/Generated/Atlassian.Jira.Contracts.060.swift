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

extension AtlassianJiraContracts1.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gadget: Gadget.Interface, Sendable {
        public protocol Interface {
            func list(dashboardId: String, _ query: AtlassianJiraContracts1.Dashboard.Gadget.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DashboardGadgetResponse
            func add(dashboardId: String, _ request: AtlassianJiraContracts1.Dashboard.Gadget.Request.Add) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DashboardGadget
            func update(dashboardId: String, gadgetId: Int64, _ request: AtlassianJiraContracts1.Dashboard.Gadget.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(dashboardId: String, gadgetId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Gadget: HTTP.Interface {}

extension AtlassianJiraContracts1.Dashboard.Gadget.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/dashboard"
        \.dashboardId
        "gadget"
        HTTP.Query.form(AtlassianJiraContracts1.Dashboard.Gadget.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Dashboard.Gadget.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/dashboard"
        \.dashboardId
        "gadget"
        HTTP.Body.json(AtlassianJiraContracts1.Dashboard.Gadget.Request.Add.self)
    }
}

extension AtlassianJiraContracts1.Dashboard.Gadget.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/dashboard"
        \.dashboardId
        "gadget"
        \.gadgetId
        HTTP.Body.json(AtlassianJiraContracts1.Dashboard.Gadget.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Dashboard.Gadget.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/dashboard"
        \.dashboardId
        "gadget"
        \.gadgetId
    }
}

extension AtlassianJiraContracts1.Dashboard.Gadget {
    public enum Request {}
}

extension AtlassianJiraContracts1.Dashboard.Gadget.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("moduleKey")
        public var moduleKey: [String]?
        public var uri: [String]?
        @Named("gadgetId")
        public var gadgetId: [Int64]?

        public init(moduleKey: [String]? = nil, uri: [String]? = nil, gadgetId: [Int64]? = nil) {
            self.moduleKey = moduleKey
            self.uri = uri
            self.gadgetId = gadgetId
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Gadget.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var color: String?
        @Named("ignoreUriAndModuleKeyValidation")
        public var ignoreUriAndModuleKeyValidation: Bool?
        @Named("moduleKey")
        public var moduleKey: String?
        public var position: Atlassian.Jira.DashboardGadgetPosition?
        public var title: String?
        public var uri: String?

        public init(
            color: String? = nil,
            ignoreUriAndModuleKeyValidation: Bool? = nil,
            moduleKey: String? = nil,
            position: Atlassian.Jira.DashboardGadgetPosition? = nil,
            title: String? = nil,
            uri: String? = nil
        ) {
            self.color = color
            self.ignoreUriAndModuleKeyValidation = ignoreUriAndModuleKeyValidation
            self.moduleKey = moduleKey
            self.position = position
            self.title = title
            self.uri = uri
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Gadget.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var color: String?
        public var position: Atlassian.Jira.DashboardGadgetPosition?
        public var title: String?

        public init(color: String? = nil, position: Atlassian.Jira.DashboardGadgetPosition? = nil, title: String? = nil) {
            self.color = color
            self.position = position
            self.title = title
        }
    }
}
