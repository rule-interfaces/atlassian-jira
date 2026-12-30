public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkProjectPermissionGrants: Hashable, Sendable, JSON.Coded {
        public var issues: [Int64]
        public var permission: String
        public var projects: [Int64]

        public init(issues: [Int64], permission: String, projects: [Int64]) {
            self.issues = issues
            self.permission = permission
            self.projects = projects
        }
    }
}
