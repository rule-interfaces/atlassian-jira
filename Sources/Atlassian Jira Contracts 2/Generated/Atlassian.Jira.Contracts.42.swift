public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignee: Assignee.Interface, Sendable {
        public protocol Interface {
            func set(
                issueIdOrKey: String,
                _ query: AtlassianJiraContracts2.Issue.Assignee.Request.SetQuery,
                _ request: AtlassianJiraContracts2.Issue.Assignee.Request.Set
            ) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issue.Assignee: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Assignee.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/issue/properties/{}")
        "rest/api/3/issue"
        \.issueIdOrKey
        "assignee"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Assignee.Request.SetQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Assignee.Request.Set.self)
    }
}

extension AtlassianJiraContracts2.Issue.Assignee {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Assignee.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetQuery: Hashable, Sendable, Form.Coded {
        @Named("notifyUsers")
        public var notifyUsers: Bool?

        public init(notifyUsers: Bool? = nil) {
            self.notifyUsers = notifyUsers
        }
    }
}

extension AtlassianJiraContracts2.Issue.Assignee.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("accountType")
        public var accountType: AtlassianJiraContracts2.Issue.Assignee.Request.Set.AccountType?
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
            accountType: AtlassianJiraContracts2.Issue.Assignee.Request.Set.AccountType? = nil,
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

extension AtlassianJiraContracts2.Issue.Assignee.Request.Set.AccountType {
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

extension AtlassianJiraContracts2.Issue.Assignee.Request.Set {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atlassian
        case app
        case customer
        case unknown
        case other(String)
    }
}
