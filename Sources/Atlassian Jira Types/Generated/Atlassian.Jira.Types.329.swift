public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransitionPayload: Hashable, Sendable, JSON.Coded {
        public var actions: [Atlassian.Jira.RulePayload]?
        public var conditions: Atlassian.Jira.ConditionGroupPayload?
        @Named("customIssueEventId")
        public var customIssueEventId: String?
        public var description: String?
        public var from: [Atlassian.Jira.FromLayoutPayload]?
        public var id: Int32?
        public var name: String?
        public var properties: [String: String]?
        public var to: Atlassian.Jira.ToLayoutPayload?
        @Named("transitionScreen")
        public var transitionScreen: Atlassian.Jira.RulePayload?
        public var triggers: [Atlassian.Jira.RulePayload]?
        public var type: Atlassian.Jira.TransitionPayload.TypeValue?
        public var validators: [Atlassian.Jira.RulePayload]?

        public init(
            actions: [Atlassian.Jira.RulePayload]? = nil,
            conditions: Atlassian.Jira.ConditionGroupPayload? = nil,
            customIssueEventId: String? = nil,
            description: String? = nil,
            from: [Atlassian.Jira.FromLayoutPayload]? = nil,
            id: Int32? = nil,
            name: String? = nil,
            properties: [String: String]? = nil,
            to: Atlassian.Jira.ToLayoutPayload? = nil,
            transitionScreen: Atlassian.Jira.RulePayload? = nil,
            triggers: [Atlassian.Jira.RulePayload]? = nil,
            type: Atlassian.Jira.TransitionPayload.TypeValue? = nil,
            validators: [Atlassian.Jira.RulePayload]? = nil
        ) {
            self.actions = actions
            self.conditions = conditions
            self.customIssueEventId = customIssueEventId
            self.description = description
            self.from = from
            self.id = id
            self.name = name
            self.properties = properties
            self.to = to
            self.transitionScreen = transitionScreen
            self.triggers = triggers
            self.type = type
            self.validators = validators
        }
    }
}

extension Atlassian.Jira.TransitionPayload.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "initial": .initial
            case "directed": .directed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .initial: "initial"
        case .directed: "directed"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.TransitionPayload {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case initial
        case directed
        case other(String)
    }
}
