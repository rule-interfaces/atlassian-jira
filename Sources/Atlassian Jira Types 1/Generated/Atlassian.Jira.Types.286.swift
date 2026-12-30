import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableWorkflowSystemRule: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("incompatibleRuleKeys")
        public var incompatibleRuleKeys: [String]
        @Named("isAvailableForInitialTransition")
        public var isAvailableForInitialTransition: Bool
        @Named("isVisible")
        public var isVisible: Bool
        public var name: String
        @Named("ruleKey")
        public var ruleKey: String
        @Named("ruleType")
        public var ruleType: Atlassian.Jira.AvailableWorkflowSystemRule.RuleType

        public init(
            description: String,
            incompatibleRuleKeys: [String],
            isAvailableForInitialTransition: Bool,
            isVisible: Bool,
            name: String,
            ruleKey: String,
            ruleType: Atlassian.Jira.AvailableWorkflowSystemRule.RuleType
        ) {
            self.description = description
            self.incompatibleRuleKeys = incompatibleRuleKeys
            self.isAvailableForInitialTransition = isAvailableForInitialTransition
            self.isVisible = isVisible
            self.name = name
            self.ruleKey = ruleKey
            self.ruleType = ruleType
        }
    }
}

extension Atlassian.Jira.AvailableWorkflowSystemRule.RuleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Condition": .condition
            case "Validator": .validator
            case "Function": .function
            case "Screen": .screen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .condition: "Condition"
        case .validator: "Validator"
        case .function: "Function"
        case .screen: "Screen"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.AvailableWorkflowSystemRule {
    public enum RuleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case condition
        case validator
        case function
        case screen
        case other(String)
    }
}
