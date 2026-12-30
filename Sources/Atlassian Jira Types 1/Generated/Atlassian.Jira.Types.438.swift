import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroupConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("conditionGroups")
        public var conditionGroups: [Atlassian.Jira.ConditionGroupConfiguration?]?
        public var conditions: [Atlassian.Jira.WorkflowRuleConfiguration?]?
        public var operation: Atlassian.Jira.ConditionGroupConfiguration.Operation?

        public init(
            conditionGroups: [Atlassian.Jira.ConditionGroupConfiguration?]? = nil,
            conditions: [Atlassian.Jira.WorkflowRuleConfiguration?]? = nil,
            operation: Atlassian.Jira.ConditionGroupConfiguration.Operation? = nil
        ) {
            self.conditionGroups = conditionGroups
            self.conditions = conditions
            self.operation = operation
        }
    }
}

extension Atlassian.Jira.ConditionGroupConfiguration.Operation {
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

extension Atlassian.Jira.ConditionGroupConfiguration {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}
