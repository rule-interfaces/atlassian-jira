import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroupPayload: Hashable, Sendable, JSON.Coded {
        @Named("conditionGroup")
        public var conditionGroup: [Atlassian.Jira.ConditionGroupPayload]?
        public var conditions: [Atlassian.Jira.RulePayload]?
        public var operation: Atlassian.Jira.ConditionGroupPayload.Operation?

        public init(conditionGroup: [Atlassian.Jira.ConditionGroupPayload]? = nil, conditions: [Atlassian.Jira.RulePayload]? = nil, operation: Atlassian.Jira.ConditionGroupPayload.Operation? = nil) {
            self.conditionGroup = conditionGroup
            self.conditions = conditions
            self.operation = operation
        }
    }
}

extension Atlassian.Jira.ConditionGroupPayload.Operation {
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

extension Atlassian.Jira.ConditionGroupPayload {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}
