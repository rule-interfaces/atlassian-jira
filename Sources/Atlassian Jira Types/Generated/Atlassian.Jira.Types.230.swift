public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JexpEvaluateCtxIssues: Hashable, Sendable, JSON.Coded {
        public var jql: Atlassian.Jira.JexpEvaluateCtxJqlIssues?

        public init(jql: Atlassian.Jira.JexpEvaluateCtxJqlIssues? = nil) {
            self.jql = jql
        }
    }
}
