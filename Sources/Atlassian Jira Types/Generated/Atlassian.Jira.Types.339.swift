public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira {
    public enum JqlQueryClauseOperand: Hashable, Sendable, JSON.Coded {
        indirect case listOperand(Atlassian.Jira.ListOperand)
        indirect case valueOperand(Atlassian.Jira.ValueOperand)
        indirect case functionOperand(Atlassian.Jira.FunctionOperand)
        indirect case keywordOperand(Atlassian.Jira.KeywordOperand)
        case other(JSON)
    }
}

extension Atlassian.Jira.JqlQueryClauseOperand {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["keyword"] == .string("empty") { return .keywordOperand(try Atlassian.Jira.KeywordOperand.coder.parse(json: json)) }
                if json.isObject && Atlassian.Jira.has(json, ["arguments", "function"]) { return .functionOperand(try Atlassian.Jira.FunctionOperand.coder.parse(json: json)) }
                if json.isObject && Atlassian.Jira.has(json, ["values"]) { return .listOperand(try Atlassian.Jira.ListOperand.coder.parse(json: json)) }
                if json.isObject && Atlassian.Jira.has(json, ["value"]) { return .valueOperand(try Atlassian.Jira.ValueOperand.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .listOperand(let value): try Atlassian.Jira.ListOperand.coder.json(value)
                case .valueOperand(let value): try Atlassian.Jira.ValueOperand.coder.json(value)
                case .functionOperand(let value): try Atlassian.Jira.FunctionOperand.coder.json(value)
                case .keywordOperand(let value): try Atlassian.Jira.KeywordOperand.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
