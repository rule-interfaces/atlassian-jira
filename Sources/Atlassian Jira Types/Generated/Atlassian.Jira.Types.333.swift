public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompoundClause: Hashable, Sendable, JSON.Coded {
        public var clauses: [Atlassian.Jira.JqlQueryClause]
        public var `operator`: Atlassian.Jira.CompoundClause.Operator

        public init(clauses: [Atlassian.Jira.JqlQueryClause], operator: Atlassian.Jira.CompoundClause.Operator) {
            self.clauses = clauses
            self.`operator` = `operator`
        }
    }
}

extension Atlassian.Jira.CompoundClause.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            case "not": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .not: "not"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CompoundClause {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case not
        case other(String)
    }
}
