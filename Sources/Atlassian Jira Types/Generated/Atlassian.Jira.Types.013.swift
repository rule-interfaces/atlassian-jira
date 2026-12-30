public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("accountType")
        public var accountType: Atlassian.Jira.User.AccountType?
        public var active: Bool?
        @Named("appType")
        public var appType: String?
        @Named("applicationRoles")
        public var applicationRoles: Atlassian.Jira.SimpleListWrapperApplicationRole?
        @Named("avatarUrls")
        public var avatarUrls: Atlassian.Jira.AvatarUrls?
        @Named("displayName")
        public var displayName: String?
        @Named("emailAddress")
        public var emailAddress: String?
        public var expand: String?
        public var groups: Atlassian.Jira.SimpleListWrapperGroupName?
        public var guest: Bool?
        public var key: String?
        public var locale: String?
        public var name: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            accountId: String? = nil,
            accountType: Atlassian.Jira.User.AccountType? = nil,
            active: Bool? = nil,
            appType: String? = nil,
            applicationRoles: Atlassian.Jira.SimpleListWrapperApplicationRole? = nil,
            avatarUrls: Atlassian.Jira.AvatarUrls? = nil,
            displayName: String? = nil,
            emailAddress: String? = nil,
            expand: String? = nil,
            groups: Atlassian.Jira.SimpleListWrapperGroupName? = nil,
            guest: Bool? = nil,
            key: String? = nil,
            locale: String? = nil,
            name: String? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            timeZone: String? = nil
        ) {
            self.accountId = accountId
            self.accountType = accountType
            self.active = active
            self.appType = appType
            self.applicationRoles = applicationRoles
            self.avatarUrls = avatarUrls
            self.displayName = displayName
            self.emailAddress = emailAddress
            self.expand = expand
            self.groups = groups
            self.guest = guest
            self.key = key
            self.locale = locale
            self.name = name
            self.`self` = _self
            self.timeZone = timeZone
        }
    }
}

extension Atlassian.Jira.User.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atlassian": .atlassian
            case "app": .app
            case "customer": .customer
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atlassian: "atlassian"
        case .app: "app"
        case .customer: "customer"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.User {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atlassian
        case app
        case customer
        case unknown
        case other(String)
    }
}
