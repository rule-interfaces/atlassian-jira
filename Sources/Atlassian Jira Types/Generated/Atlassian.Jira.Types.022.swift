public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionDetails: Hashable, Sendable, JSON.Coded {
        @Named("editPermissions")
        public var editPermissions: [Atlassian.Jira.SharePermission]
        @Named("sharePermissions")
        public var sharePermissions: [Atlassian.Jira.SharePermission]

        public init(editPermissions: [Atlassian.Jira.SharePermission], sharePermissions: [Atlassian.Jira.SharePermission]) {
            self.editPermissions = editPermissions
            self.sharePermissions = sharePermissions
        }
    }
}
