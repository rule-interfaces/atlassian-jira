public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueMatches: Hashable, Sendable, JSON.Coded {
        public var matches: [Atlassian.Jira.IssueMatchesForJQL]

        public init(matches: [Atlassian.Jira.IssueMatchesForJQL]) {
            self.matches = matches
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParsedJqlQueries: Hashable, Sendable, JSON.Coded {
        public var queries: [Atlassian.Jira.ParsedJqlQuery]

        public init(queries: [Atlassian.Jira.ParsedJqlQuery]) {
            self.queries = queries
        }
    }
}
