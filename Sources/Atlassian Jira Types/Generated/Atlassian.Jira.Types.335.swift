public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldWasClause: Hashable, Sendable, JSON.Coded {
        public var field: Atlassian.Jira.JqlQueryField
        public var operand: Atlassian.Jira.JqlQueryClauseOperand
        public var `operator`: Atlassian.Jira.FieldWasClause.Operator
        public var predicates: [Atlassian.Jira.JqlQueryClauseTimePredicate]

        public init(
            field: Atlassian.Jira.JqlQueryField,
            operand: Atlassian.Jira.JqlQueryClauseOperand,
            operator: Atlassian.Jira.FieldWasClause.Operator,
            predicates: [Atlassian.Jira.JqlQueryClauseTimePredicate]
        ) {
            self.field = field
            self.operand = operand
            self.`operator` = `operator`
            self.predicates = predicates
        }
    }
}

extension Atlassian.Jira.FieldWasClause.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "was": .was
            case "was in": .wasIn
            case "was not in": .wasNotIn
            case "was not": .wasNot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .was: "was"
        case .wasIn: "was in"
        case .wasNotIn: "was not in"
        case .wasNot: "was not"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.FieldWasClause {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case was
        case wasIn
        case wasNotIn
        case wasNot
        case other(String)
    }
}
