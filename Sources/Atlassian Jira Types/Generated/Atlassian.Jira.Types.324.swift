public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlQueryOrderByClause: Hashable, Sendable, JSON.Coded {
        public var fields: [Atlassian.Jira.JqlQueryOrderByClauseElement]

        public init(fields: [Atlassian.Jira.JqlQueryOrderByClauseElement]) {
            self.fields = fields
        }
    }
}
