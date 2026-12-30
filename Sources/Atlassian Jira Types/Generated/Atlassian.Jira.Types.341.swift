public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowCompoundCondition: Hashable, Sendable, JSON.Coded {
        public var conditions: [Atlassian.Jira.WorkflowCondition]
        @Named("nodeType")
        public var nodeType: String
        public var `operator`: Atlassian.Jira.WorkflowCompoundCondition.Operator

        public init(conditions: [Atlassian.Jira.WorkflowCondition], nodeType: String, operator: Atlassian.Jira.WorkflowCompoundCondition.Operator) {
            self.conditions = conditions
            self.nodeType = nodeType
            self.`operator` = `operator`
        }
    }
}

extension Atlassian.Jira.WorkflowCompoundCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.WorkflowCompoundCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
