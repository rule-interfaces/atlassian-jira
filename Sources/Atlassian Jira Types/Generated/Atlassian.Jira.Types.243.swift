public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectIssueCreateMetadata: Hashable, Sendable, JSON.Coded {
        @Named("avatarUrls")
        public var avatarUrls: Atlassian.Jira.AvatarUrls?
        public var expand: String?
        public var id: String?
        public var issuetypes: [Atlassian.Jira.IssueTypeIssueCreateMetadata]?
        public var key: String?
        public var name: String?
        public var `self`: String?

        public init(
            avatarUrls: Atlassian.Jira.AvatarUrls? = nil,
            expand: String? = nil,
            id: String? = nil,
            issuetypes: [Atlassian.Jira.IssueTypeIssueCreateMetadata]? = nil,
            key: String? = nil,
            name: String? = nil,
            self _self: String? = nil
        ) {
            self.avatarUrls = avatarUrls
            self.expand = expand
            self.id = id
            self.issuetypes = issuetypes
            self.key = key
            self.name = name
            self.`self` = _self
        }
    }
}
