public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRecipients: Hashable, Sendable, JSON.Coded {
        public var assignee: Bool?
        @Named("groupIds")
        public var groupIds: [String]?
        public var groups: [Atlassian.Jira.GroupName]?
        public var reporter: Bool?
        public var users: [Atlassian.Jira.UserDetails]?
        public var voters: Bool?
        public var watchers: Bool?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            assignee: Bool? = nil,
            groupIds: [String]? = nil,
            groups: [Atlassian.Jira.GroupName]? = nil,
            reporter: Bool? = nil,
            users: [Atlassian.Jira.UserDetails]? = nil,
            voters: Bool? = nil,
            watchers: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.assignee = assignee
            self.groupIds = groupIds
            self.groups = groups
            self.reporter = reporter
            self.users = users
            self.voters = voters
            self.watchers = watchers
            self.additional = additional
        }
    }
}
