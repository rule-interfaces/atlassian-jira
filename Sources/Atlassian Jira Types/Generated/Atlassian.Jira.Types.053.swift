public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var expand: String?
        @Named("groupId")
        public var groupId: String?
        public var name: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var users: Atlassian.Jira.PagedListUserDetailsApplicationUser?

        public init(
            expand: String? = nil,
            groupId: String? = nil,
            name: String? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            users: Atlassian.Jira.PagedListUserDetailsApplicationUser? = nil
        ) {
            self.expand = expand
            self.groupId = groupId
            self.name = name
            self.`self` = _self
            self.users = users
        }
    }
}
