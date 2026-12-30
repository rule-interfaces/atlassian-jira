import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableWorkflowConnectRule: Hashable, Sendable, JSON.Coded {
        @Named("addonKey")
        public var addonKey: String?
        @Named("createUrl")
        public var createUrl: String?
        public var description: String?
        @Named("editUrl")
        public var editUrl: String?
        @Named("moduleKey")
        public var moduleKey: String?
        public var name: String?
        @Named("ruleKey")
        public var ruleKey: String?
        @Named("ruleType")
        public var ruleType: Atlassian.Jira.AvailableWorkflowConnectRule.RuleType?
        @Named("viewUrl")
        public var viewUrl: String?

        public init(
            addonKey: String? = nil,
            createUrl: String? = nil,
            description: String? = nil,
            editUrl: String? = nil,
            moduleKey: String? = nil,
            name: String? = nil,
            ruleKey: String? = nil,
            ruleType: Atlassian.Jira.AvailableWorkflowConnectRule.RuleType? = nil,
            viewUrl: String? = nil
        ) {
            self.addonKey = addonKey
            self.createUrl = createUrl
            self.description = description
            self.editUrl = editUrl
            self.moduleKey = moduleKey
            self.name = name
            self.ruleKey = ruleKey
            self.ruleType = ruleType
            self.viewUrl = viewUrl
        }
    }
}

extension Atlassian.Jira.AvailableWorkflowConnectRule.RuleType {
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

extension Atlassian.Jira.AvailableWorkflowConnectRule {
    public enum RuleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case condition
        case validator
        case function
        case screen
        case other(String)
    }
}
