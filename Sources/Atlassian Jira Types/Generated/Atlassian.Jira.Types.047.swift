public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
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
