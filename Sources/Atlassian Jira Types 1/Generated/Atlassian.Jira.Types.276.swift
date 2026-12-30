public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserPickerUser: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("accountType")
        public var accountType: Atlassian.Jira.UserPickerUser.AccountType?
        @Named("avatarUrl")
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("displayName")
        public var displayName: String?
        public var html: String?
        public var key: String?
        public var name: String?

        public init(
            accountId: String? = nil,
            accountType: Atlassian.Jira.UserPickerUser.AccountType? = nil,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            displayName: String? = nil,
            html: String? = nil,
            key: String? = nil,
            name: String? = nil
        ) {
            self.accountId = accountId
            self.accountType = accountType
            self.avatarUrl = avatarUrl
            self.displayName = displayName
            self.html = html
            self.key = key
            self.name = name
        }
    }
}

extension Atlassian.Jira.UserPickerUser.AccountType {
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

extension Atlassian.Jira.UserPickerUser {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atlassian
        case app
        case customer
        case unknown
        case other(String)
    }
}
