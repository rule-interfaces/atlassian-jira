public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFieldOptionScope: Hashable, Sendable, JSON.Coded {
        public var global: Atlassian.Jira.GlobalScope?
        public var projects: [Int64]?
        public var projects2: [Atlassian.Jira.ProjectScope]?

        public init(global: Atlassian.Jira.GlobalScope? = nil, projects: [Int64]? = nil, projects2: [Atlassian.Jira.ProjectScope]? = nil) {
            self.global = global
            self.projects = projects
            self.projects2 = projects2
        }
    }
}
