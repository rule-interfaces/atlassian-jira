public import Atlassian_Jira_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Filter: Filter.Interface, Sendable {
        public protocol Interface {
            var defaultShareScope: AtlassianJiraContracts2.Filter.DefaultShareScope { get }
            var favourite: AtlassianJiraContracts2.Filter.Favourite { get }
            var my: AtlassianJiraContracts2.Filter.My { get }
            var search: AtlassianJiraContracts2.Filter.Search { get }
            var columns: AtlassianJiraContracts2.Filter.Columns { get }
            var owner: AtlassianJiraContracts2.Filter.Owner { get }
            var permission: AtlassianJiraContracts2.Filter.Permission { get }
            func create(
                _ query: AtlassianJiraContracts2.Filter.Request.CreateQuery,
                _ request: AtlassianJiraContracts2.Filter.Request.Create
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Filter
            func get(id: Int64, _ query: AtlassianJiraContracts2.Filter.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Filter
            func update(
                id: Int64,
                _ query: AtlassianJiraContracts2.Filter.Request.UpdateQuery,
                _ request: AtlassianJiraContracts2.Filter.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Filter
            func delete(id: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Filter: HTTP.Interface {}

extension AtlassianJiraContracts2.Filter.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/filter"
        HTTP.Query.form(AtlassianJiraContracts2.Filter.Request.CreateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Filter.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.Filter.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/filter/defaultShareScope", "rest/api/3/filter/favourite", "rest/api/3/filter/my", "rest/api/3/filter/search")
        "rest/api/3/filter"
        \.id
        HTTP.Query.form(AtlassianJiraContracts2.Filter.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Filter.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/filter/defaultShareScope")
        "rest/api/3/filter"
        \.id
        HTTP.Query.form(AtlassianJiraContracts2.Filter.Request.UpdateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Filter.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Filter.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/filter"
        \.id
    }
}

extension AtlassianJiraContracts2.Filter {
    public enum Request {}
}

extension AtlassianJiraContracts2.Filter.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        @Named("overrideSharePermissions")
        public var overrideSharePermissions: Bool?

        public init(expand: String? = nil, overrideSharePermissions: Bool? = nil) {
            self.expand = expand
            self.overrideSharePermissions = overrideSharePermissions
        }
    }
}

extension AtlassianJiraContracts2.Filter.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("approximateLastUsed")
        public var approximateLastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("editPermissions")
        public var editPermissions: [Atlassian.Jira.SharePermission]?
        public var favourite: Bool?
        @Named("favouritedCount")
        public var favouritedCount: Int64?
        public var id: String?
        public var jql: String?
        public var owner: Atlassian.Jira.User?
        @Named("searchUrl")
        public var searchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("sharePermissions")
        public var sharePermissions: [Atlassian.Jira.SharePermission]?
        @Named("sharedUsers")
        public var sharedUsers: Atlassian.Jira.UserList?
        public var subscriptions: Atlassian.Jira.FilterSubscriptionsList?
        @Named("viewUrl")
        public var viewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            name: String,
            approximateLastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            editPermissions: [Atlassian.Jira.SharePermission]? = nil,
            favourite: Bool? = nil,
            favouritedCount: Int64? = nil,
            id: String? = nil,
            jql: String? = nil,
            owner: Atlassian.Jira.User? = nil,
            searchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sharePermissions: [Atlassian.Jira.SharePermission]? = nil,
            sharedUsers: Atlassian.Jira.UserList? = nil,
            subscriptions: Atlassian.Jira.FilterSubscriptionsList? = nil,
            viewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.name = name
            self.approximateLastUsed = approximateLastUsed
            self.description = description
            self.editPermissions = editPermissions
            self.favourite = favourite
            self.favouritedCount = favouritedCount
            self.id = id
            self.jql = jql
            self.owner = owner
            self.searchUrl = searchUrl
            self.`self` = _self
            self.sharePermissions = sharePermissions
            self.sharedUsers = sharedUsers
            self.subscriptions = subscriptions
            self.viewUrl = viewUrl
        }
    }
}

extension AtlassianJiraContracts2.Filter.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        @Named("overrideSharePermissions")
        public var overrideSharePermissions: Bool?

        public init(expand: String? = nil, overrideSharePermissions: Bool? = nil) {
            self.expand = expand
            self.overrideSharePermissions = overrideSharePermissions
        }
    }
}

extension AtlassianJiraContracts2.Filter.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        @Named("overrideSharePermissions")
        public var overrideSharePermissions: Bool?

        public init(expand: String? = nil, overrideSharePermissions: Bool? = nil) {
            self.expand = expand
            self.overrideSharePermissions = overrideSharePermissions
        }
    }
}

extension AtlassianJiraContracts2.Filter.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("approximateLastUsed")
        public var approximateLastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("editPermissions")
        public var editPermissions: [Atlassian.Jira.SharePermission]?
        public var favourite: Bool?
        @Named("favouritedCount")
        public var favouritedCount: Int64?
        public var id: String?
        public var jql: String?
        public var owner: Atlassian.Jira.User?
        @Named("searchUrl")
        public var searchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("sharePermissions")
        public var sharePermissions: [Atlassian.Jira.SharePermission]?
        @Named("sharedUsers")
        public var sharedUsers: Atlassian.Jira.UserList?
        public var subscriptions: Atlassian.Jira.FilterSubscriptionsList?
        @Named("viewUrl")
        public var viewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            name: String,
            approximateLastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            editPermissions: [Atlassian.Jira.SharePermission]? = nil,
            favourite: Bool? = nil,
            favouritedCount: Int64? = nil,
            id: String? = nil,
            jql: String? = nil,
            owner: Atlassian.Jira.User? = nil,
            searchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sharePermissions: [Atlassian.Jira.SharePermission]? = nil,
            sharedUsers: Atlassian.Jira.UserList? = nil,
            subscriptions: Atlassian.Jira.FilterSubscriptionsList? = nil,
            viewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.name = name
            self.approximateLastUsed = approximateLastUsed
            self.description = description
            self.editPermissions = editPermissions
            self.favourite = favourite
            self.favouritedCount = favouritedCount
            self.id = id
            self.jql = jql
            self.owner = owner
            self.searchUrl = searchUrl
            self.`self` = _self
            self.sharePermissions = sharePermissions
            self.sharedUsers = sharedUsers
            self.subscriptions = subscriptions
            self.viewUrl = viewUrl
        }
    }
}
