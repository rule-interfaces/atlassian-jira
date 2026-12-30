public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SanitizedJqlQueries: Hashable, Sendable, JSON.Coded {
        public var queries: [Atlassian.Jira.SanitizedJqlQuery]?

        public init(queries: [Atlassian.Jira.SanitizedJqlQuery]? = nil) {
            self.queries = queries
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String: Atlassian.Jira.UserPermission]?

        public init(permissions: [String: Atlassian.Jira.UserPermission]? = nil) {
            self.permissions = permissions
        }
    }
}
