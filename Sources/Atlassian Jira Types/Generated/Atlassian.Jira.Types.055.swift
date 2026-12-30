public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FoundUsersAndGroups: Hashable, Sendable, JSON.Coded {
        public var groups: Atlassian.Jira.FoundGroups?
        public var users: Atlassian.Jira.FoundUsers?

        public init(groups: Atlassian.Jira.FoundGroups? = nil, users: Atlassian.Jira.FoundUsers? = nil) {
            self.groups = groups
            self.users = users
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct License: Hashable, Sendable, JSON.Coded {
        public var applications: [Atlassian.Jira.LicensedApplication]

        public init(applications: [Atlassian.Jira.LicensedApplication]) {
            self.applications = applications
        }
    }
}
