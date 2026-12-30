public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesMeta: Hashable, Sendable, JSON.Coded {
        public var jql: Atlassian.Jira.IssuesJqlMetaData?

        public init(jql: Atlassian.Jira.IssuesJqlMetaData? = nil) {
            self.jql = jql
        }
    }
}
