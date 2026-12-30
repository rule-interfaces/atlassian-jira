import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableWorkflowForgeRule: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        @Named("ruleKey")
        public var ruleKey: String?
        @Named("ruleType")
        public var ruleType: Atlassian.Jira.AvailableWorkflowForgeRule.RuleType?

        public init(description: String? = nil, id: String? = nil, name: String? = nil, ruleKey: String? = nil, ruleType: Atlassian.Jira.AvailableWorkflowForgeRule.RuleType? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.ruleKey = ruleKey
            self.ruleType = ruleType
        }
    }
}

extension Atlassian.Jira.AvailableWorkflowForgeRule.RuleType {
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

extension Atlassian.Jira.AvailableWorkflowForgeRule {
    public enum RuleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case condition
        case validator
        case function
        case screen
        case other(String)
    }
}
