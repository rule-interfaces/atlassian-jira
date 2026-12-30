public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlQuery: Hashable, Sendable, JSON.Coded {
        @Named("orderBy")
        public var orderBy: Atlassian.Jira.JqlQueryOrderByClause?
        public var `where`: Atlassian.Jira.JqlQueryClause?

        public init(orderBy: Atlassian.Jira.JqlQueryOrderByClause? = nil, where: Atlassian.Jira.JqlQueryClause? = nil) {
            self.orderBy = orderBy
            self.`where` = `where`
        }
    }
}
