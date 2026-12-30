public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira {
    public enum WorkflowCondition: Hashable, Sendable, JSON.Coded {
        indirect case workflowSimpleCondition(Atlassian.Jira.WorkflowSimpleCondition)
        indirect case workflowCompoundCondition(Atlassian.Jira.WorkflowCompoundCondition)
        case other(JSON)
    }
}

extension Atlassian.Jira.WorkflowCondition {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["nodeType"] == .string("compound") { return .workflowCompoundCondition(try Atlassian.Jira.WorkflowCompoundCondition.coder.parse(json: json)) }
                if json.isObject && json["nodeType"] == .string("simple") { return .workflowSimpleCondition(try Atlassian.Jira.WorkflowSimpleCondition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowSimpleCondition(let value): try Atlassian.Jira.WorkflowSimpleCondition.coder.json(value)
                case .workflowCompoundCondition(let value): try Atlassian.Jira.WorkflowCompoundCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
