import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkPermissionGrants: Hashable, Sendable, JSON.Coded {
        @Named("globalPermissions")
        public var globalPermissions: [String]
        @Named("projectPermissions")
        public var projectPermissions: [Atlassian.Jira.BulkProjectPermissionGrants]

        public init(globalPermissions: [String], projectPermissions: [Atlassian.Jira.BulkProjectPermissionGrants]) {
            self.globalPermissions = globalPermissions
            self.projectPermissions = projectPermissions
        }
    }
}
