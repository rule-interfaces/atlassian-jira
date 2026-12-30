public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlQueryOrderByClauseElement: Hashable, Sendable, JSON.Coded {
        public var field: Atlassian.Jira.JqlQueryField
        public var direction: Atlassian.Jira.JqlQueryOrderByClauseElement.Direction?

        public init(field: Atlassian.Jira.JqlQueryField, direction: Atlassian.Jira.JqlQueryOrderByClauseElement.Direction? = nil) {
            self.field = field
            self.direction = direction
        }
    }
}

extension Atlassian.Jira.JqlQueryOrderByClauseElement.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.JqlQueryOrderByClauseElement {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
