public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira {
    public enum JqlQueryClause: Hashable, Sendable, JSON.Coded {
        indirect case compoundClause(Atlassian.Jira.CompoundClause)
        indirect case fieldValueClause(Atlassian.Jira.FieldValueClause)
        indirect case fieldWasClause(Atlassian.Jira.FieldWasClause)
        indirect case fieldChangedClause(Atlassian.Jira.FieldChangedClause)
        case other(JSON)
    }
}

extension Atlassian.Jira.JqlQueryClause {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operator"] == .string("changed") { return .fieldChangedClause(try Atlassian.Jira.FieldChangedClause.coder.parse(json: json)) }
                if json.isObject && Atlassian.Jira.has(json, ["field", "operand", "operator", "predicates"]) { return .fieldWasClause(try Atlassian.Jira.FieldWasClause.coder.parse(json: json)) }
                if json.isObject && Atlassian.Jira.has(json, ["field", "operand", "operator"]) { return .fieldValueClause(try Atlassian.Jira.FieldValueClause.coder.parse(json: json)) }
                if json.isObject && Atlassian.Jira.has(json, ["clauses", "operator"]) { return .compoundClause(try Atlassian.Jira.CompoundClause.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .compoundClause(let value): try Atlassian.Jira.CompoundClause.coder.json(value)
                case .fieldValueClause(let value): try Atlassian.Jira.FieldValueClause.coder.json(value)
                case .fieldWasClause(let value): try Atlassian.Jira.FieldWasClause.coder.json(value)
                case .fieldChangedClause(let value): try Atlassian.Jira.FieldChangedClause.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
