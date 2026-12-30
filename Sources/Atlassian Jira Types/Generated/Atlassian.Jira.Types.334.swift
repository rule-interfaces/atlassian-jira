public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldValueClause: Hashable, Sendable, JSON.Coded {
        public var field: Atlassian.Jira.JqlQueryField
        public var operand: Atlassian.Jira.JqlQueryClauseOperand
        public var `operator`: String

        public init(field: Atlassian.Jira.JqlQueryField, operand: Atlassian.Jira.JqlQueryClauseOperand, operator: String) {
            self.field = field
            self.operand = operand
            self.`operator` = `operator`
        }
    }
}
