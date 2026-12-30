public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserBean: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var active: Bool?
        @Named("avatarUrls")
        public var avatarUrls: Atlassian.Jira.UserAvatarUrls?
        @Named("displayName")
        public var displayName: String?
        public var key: String?
        public var name: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountId: String? = nil,
            active: Bool? = nil,
            avatarUrls: Atlassian.Jira.UserAvatarUrls? = nil,
            displayName: String? = nil,
            key: String? = nil,
            name: String? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountId = accountId
            self.active = active
            self.avatarUrls = avatarUrls
            self.displayName = displayName
            self.key = key
            self.name = name
            self.`self` = _self
        }
    }
}
