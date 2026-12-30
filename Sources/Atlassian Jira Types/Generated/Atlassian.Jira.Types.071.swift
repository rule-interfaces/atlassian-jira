public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDetails: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("accountType")
        public var accountType: String?
        public var active: Bool?
        @Named("avatarUrls")
        public var avatarUrls: Atlassian.Jira.AvatarUrls?
        @Named("displayName")
        public var displayName: String?
        @Named("emailAddress")
        public var emailAddress: String?
        public var key: String?
        public var name: String?
        public var `self`: String?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            accountId: String? = nil,
            accountType: String? = nil,
            active: Bool? = nil,
            avatarUrls: Atlassian.Jira.AvatarUrls? = nil,
            displayName: String? = nil,
            emailAddress: String? = nil,
            key: String? = nil,
            name: String? = nil,
            self _self: String? = nil,
            timeZone: String? = nil
        ) {
            self.accountId = accountId
            self.accountType = accountType
            self.active = active
            self.avatarUrls = avatarUrls
            self.displayName = displayName
            self.emailAddress = emailAddress
            self.key = key
            self.name = name
            self.`self` = _self
            self.timeZone = timeZone
        }
    }
}
