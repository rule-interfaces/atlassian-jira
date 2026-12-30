public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSchemeId: Hashable, Sendable, JSON.Coded {
        public var id: String
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(id: String, additional: [String: JSON] = [:]) {
            self.id = id
            self.additional = additional
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkProjectPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]
        public var issues: [Int64]?
        public var projects: [Int64]?

        public init(permissions: [String], issues: [Int64]? = nil, projects: [Int64]? = nil) {
            self.permissions = permissions
            self.issues = issues
            self.projects = projects
        }
    }
}
