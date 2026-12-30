public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldChangedClause: Hashable, Sendable, JSON.Coded {
        public var field: Atlassian.Jira.JqlQueryField
        public let `operator`: Atlassian.Jira.FieldChangedClause.Operator
        public var predicates: [Atlassian.Jira.JqlQueryClauseTimePredicate]

        public init(field: Atlassian.Jira.JqlQueryField, predicates: [Atlassian.Jira.JqlQueryClauseTimePredicate]) {
            self.field = field
            self.predicates = predicates
            self.`operator` = .changed
        }

        private init(field: Atlassian.Jira.JqlQueryField, operator: Atlassian.Jira.FieldChangedClause.Operator, predicates: [Atlassian.Jira.JqlQueryClauseTimePredicate]) {
            self.field = field
            self.`operator` = `operator`
            self.predicates = predicates
        }
    }
}

extension Atlassian.Jira.FieldChangedClause.Operator {
    public var description: String { rawValue }
}

extension Atlassian.Jira.FieldChangedClause {
    public enum Operator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changed
    }
}
