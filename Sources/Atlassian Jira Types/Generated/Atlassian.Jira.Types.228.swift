public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JexpIssues: Hashable, Sendable, JSON.Coded {
        public var jql: Atlassian.Jira.JexpJqlIssues?

        public init(jql: Atlassian.Jira.JexpJqlIssues? = nil) {
            self.jql = jql
        }
    }
}
