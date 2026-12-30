public import JSON

extension Atlassian.Jira {
    public enum CustomContextVariable: Hashable, Sendable, JSON.Coded {
        indirect case userContextVariable(Atlassian.Jira.UserContextVariable)
        indirect case issueContextVariable(Atlassian.Jira.IssueContextVariable)
        indirect case jsonContextVariable(Atlassian.Jira.JsonContextVariable)
        case other(JSON)
    }
}

extension Atlassian.Jira.CustomContextVariable {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .userContextVariable(try Atlassian.Jira.UserContextVariable.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("issue") { return .issueContextVariable(try Atlassian.Jira.IssueContextVariable.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json") { return .jsonContextVariable(try Atlassian.Jira.JsonContextVariable.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userContextVariable(let value): try Atlassian.Jira.UserContextVariable.coder.json(value)
                case .issueContextVariable(let value): try Atlassian.Jira.IssueContextVariable.coder.json(value)
                case .jsonContextVariable(let value): try Atlassian.Jira.JsonContextVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
