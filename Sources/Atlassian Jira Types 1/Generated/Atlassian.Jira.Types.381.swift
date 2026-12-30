import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroupUpdate: Hashable, Sendable, JSON.Coded {
        public var operation: Atlassian.Jira.ConditionGroupUpdate.Operation
        @Named("conditionGroups")
        public var conditionGroups: [Atlassian.Jira.ConditionGroupUpdate?]?
        public var conditions: [Atlassian.Jira.WorkflowRuleConfiguration?]?

        public init(
            operation: Atlassian.Jira.ConditionGroupUpdate.Operation,
            conditionGroups: [Atlassian.Jira.ConditionGroupUpdate?]? = nil,
            conditions: [Atlassian.Jira.WorkflowRuleConfiguration?]? = nil
        ) {
            self.operation = operation
            self.conditionGroups = conditionGroups
            self.conditions = conditions
        }
    }
}

extension Atlassian.Jira.ConditionGroupUpdate.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ConditionGroupUpdate {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}
