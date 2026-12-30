public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermittedProjects: Hashable, Sendable, JSON.Coded {
        public var projects: [Atlassian.Jira.ProjectIdentifier]?

        public init(projects: [Atlassian.Jira.ProjectIdentifier]? = nil) {
            self.projects = projects
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionGrants: Hashable, Sendable, JSON.Coded {
        public var expand: String?
        public var permissions: [Atlassian.Jira.PermissionGrant]?

        public init(expand: String? = nil, permissions: [Atlassian.Jira.PermissionGrant]? = nil) {
            self.expand = expand
            self.permissions = permissions
        }
    }
}
