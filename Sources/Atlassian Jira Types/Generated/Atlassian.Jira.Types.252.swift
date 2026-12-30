public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSecurityLevelMember: Hashable, Sendable, JSON.Coded {
        public var holder: Atlassian.Jira.PermissionHolder
        public var id: Int64
        @Named("issueSecurityLevelId")
        public var issueSecurityLevelId: Int64

        public init(holder: Atlassian.Jira.PermissionHolder, id: Int64, issueSecurityLevelId: Int64) {
            self.holder = holder
            self.id = id
            self.issueSecurityLevelId = issueSecurityLevelId
        }
    }
}
