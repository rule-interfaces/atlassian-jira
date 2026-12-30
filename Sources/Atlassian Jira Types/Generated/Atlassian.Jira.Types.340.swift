public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlQueryClauseTimePredicate: Hashable, Sendable, JSON.Coded {
        public var operand: Atlassian.Jira.JqlQueryClauseOperand
        public var `operator`: Atlassian.Jira.JqlQueryClauseTimePredicate.Operator

        public init(operand: Atlassian.Jira.JqlQueryClauseOperand, operator: Atlassian.Jira.JqlQueryClauseTimePredicate.Operator) {
            self.operand = operand
            self.`operator` = `operator`
        }
    }
}

extension Atlassian.Jira.JqlQueryClauseTimePredicate.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "before": .before
            case "after": .after
            case "from": .from
            case "to": .to
            case "on": .on
            case "during": .during
            case "by": .by
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .before: "before"
        case .after: "after"
        case .from: "from"
        case .to: "to"
        case .on: "on"
        case .during: "during"
        case .by: "by"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.JqlQueryClauseTimePredicate {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case before
        case after
        case from
        case to
        case on
        case during
        case by
        case other(String)
    }
}
