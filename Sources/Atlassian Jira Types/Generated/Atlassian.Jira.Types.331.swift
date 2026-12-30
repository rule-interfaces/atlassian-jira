public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewConditionGroupConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("conditionGroups")
        public var conditionGroups: [Atlassian.Jira.PreviewConditionGroupConfiguration?]?
        public var conditions: [Atlassian.Jira.PreviewRuleConfiguration?]?
        public var operation: Atlassian.Jira.PreviewConditionGroupConfiguration.Operation?

        public init(
            conditionGroups: [Atlassian.Jira.PreviewConditionGroupConfiguration?]? = nil,
            conditions: [Atlassian.Jira.PreviewRuleConfiguration?]? = nil,
            operation: Atlassian.Jira.PreviewConditionGroupConfiguration.Operation? = nil
        ) {
            self.conditionGroups = conditionGroups
            self.conditions = conditions
            self.operation = operation
        }
    }
}

extension Atlassian.Jira.PreviewConditionGroupConfiguration.Operation {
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

extension Atlassian.Jira.PreviewConditionGroupConfiguration {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}
