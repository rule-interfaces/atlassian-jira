public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRecipientsRestrictions: Hashable, Sendable, JSON.Coded {
        @Named("groupIds")
        public var groupIds: [String]?
        public var groups: [Atlassian.Jira.GroupName]?
        public var permissions: [Atlassian.Jira.RestrictedPermission]?

        public init(groupIds: [String]? = nil, groups: [Atlassian.Jira.GroupName]? = nil, permissions: [Atlassian.Jira.RestrictedPermission]? = nil) {
            self.groupIds = groupIds
            self.groups = groups
            self.permissions = permissions
        }
    }
}
