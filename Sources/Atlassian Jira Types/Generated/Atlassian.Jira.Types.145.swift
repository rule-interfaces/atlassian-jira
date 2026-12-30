public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectIssueSecurityLevels: Hashable, Sendable, JSON.Coded {
        public var levels: [Atlassian.Jira.SecurityLevel]

        public init(levels: [Atlassian.Jira.SecurityLevel]) {
            self.levels = levels
        }
    }
}
