public import Atlassian_Jira_Types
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

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboard: Dashboard.Interface, Sendable {
        public protocol Interface {
            var bulk: AtlassianJiraContracts1.Dashboard.Bulk { get }
            var gadgets: AtlassianJiraContracts1.Dashboard.Gadgets { get }
            var search: AtlassianJiraContracts1.Dashboard.Search { get }
            var gadget: AtlassianJiraContracts1.Dashboard.Gadget { get }
            var items: AtlassianJiraContracts1.Dashboard.Items { get }
            func list(_ query: AtlassianJiraContracts1.Dashboard.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfDashboards
            func create(
                _ query: AtlassianJiraContracts1.Dashboard.Request.CreateQuery,
                _ request: AtlassianJiraContracts1.Dashboard.Request.Create
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Dashboard
            func get(dashboardId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Dashboard
            func update(
                dashboardId: String,
                _ query: AtlassianJiraContracts1.Dashboard.Request.UpdateQuery,
                _ request: AtlassianJiraContracts1.Dashboard.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Dashboard
            func delete(dashboardId: String) async throws(Atlassian.Jira.Failure)
            func copy(
                dashboardId: String,
                _ query: AtlassianJiraContracts1.Dashboard.Request.CopyQuery,
                _ request: AtlassianJiraContracts1.Dashboard.Request.Copy
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Dashboard
        }
    }
}

extension AtlassianJiraContracts1.Dashboard: HTTP.Interface {}

extension AtlassianJiraContracts1.Dashboard.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/dashboard"
        HTTP.Query.form(AtlassianJiraContracts1.Dashboard.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Dashboard.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/dashboard"
        HTTP.Query.form(AtlassianJiraContracts1.Dashboard.Request.CreateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.Dashboard.Request.Create.self)
    }
}

extension AtlassianJiraContracts1.Dashboard.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/dashboard/gadgets", "rest/api/3/dashboard/search")
        "rest/api/3/dashboard"
        \.dashboardId
    }
}

extension AtlassianJiraContracts1.Dashboard.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/dashboard"
        \.dashboardId
        HTTP.Query.form(AtlassianJiraContracts1.Dashboard.Request.UpdateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.Dashboard.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Dashboard.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/dashboard"
        \.dashboardId
    }
}

extension AtlassianJiraContracts1.Dashboard.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/dashboard"
        \.dashboardId
        "copy"
        HTTP.Query.form(AtlassianJiraContracts1.Dashboard.Request.CopyQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.Dashboard.Request.Copy.self)
    }
}

extension AtlassianJiraContracts1.Dashboard {
    public enum Request {}
}

extension AtlassianJiraContracts1.Dashboard.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: AtlassianJiraContracts1.Dashboard.Request.ListQuery.Filter?
        @Named("startAt")
        public var startAt: Int32?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(filter: AtlassianJiraContracts1.Dashboard.Request.ListQuery.Filter? = nil, startAt: Int32? = nil, maxResults: Int32? = nil) {
            self.filter = filter
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("extendAdminPermissions")
        public var extendAdminPermissions: Bool?

        public init(extendAdminPermissions: Bool? = nil) {
            self.extendAdminPermissions = extendAdminPermissions
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("editPermissions")
        public var editPermissions: [Atlassian.Jira.SharePermission]
        public var name: String
        @Named("sharePermissions")
        public var sharePermissions: [Atlassian.Jira.SharePermission]
        public var description: String?

        public init(editPermissions: [Atlassian.Jira.SharePermission], name: String, sharePermissions: [Atlassian.Jira.SharePermission], description: String? = nil) {
            self.editPermissions = editPermissions
            self.name = name
            self.sharePermissions = sharePermissions
            self.description = description
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("extendAdminPermissions")
        public var extendAdminPermissions: Bool?

        public init(extendAdminPermissions: Bool? = nil) {
            self.extendAdminPermissions = extendAdminPermissions
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("editPermissions")
        public var editPermissions: [Atlassian.Jira.SharePermission]
        public var name: String
        @Named("sharePermissions")
        public var sharePermissions: [Atlassian.Jira.SharePermission]
        public var description: String?

        public init(editPermissions: [Atlassian.Jira.SharePermission], name: String, sharePermissions: [Atlassian.Jira.SharePermission], description: String? = nil) {
            self.editPermissions = editPermissions
            self.name = name
            self.sharePermissions = sharePermissions
            self.description = description
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyQuery: Hashable, Sendable, Form.Coded {
        @Named("extendAdminPermissions")
        public var extendAdminPermissions: Bool?

        public init(extendAdminPermissions: Bool? = nil) {
            self.extendAdminPermissions = extendAdminPermissions
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        @Named("editPermissions")
        public var editPermissions: [Atlassian.Jira.SharePermission]
        public var name: String
        @Named("sharePermissions")
        public var sharePermissions: [Atlassian.Jira.SharePermission]
        public var description: String?

        public init(editPermissions: [Atlassian.Jira.SharePermission], name: String, sharePermissions: [Atlassian.Jira.SharePermission], description: String? = nil) {
            self.editPermissions = editPermissions
            self.name = name
            self.sharePermissions = sharePermissions
            self.description = description
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Request.ListQuery.Filter {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts1.Dashboard.Request.ListQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case my
        case favourite
    }
}
