public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransitionPreview: Hashable, Sendable, JSON.Coded {
        public var actions: [Atlassian.Jira.PreviewRuleConfiguration?]?
        public var conditions: Atlassian.Jira.PreviewConditionGroupConfiguration?
        @Named("customIssueEventId")
        public var customIssueEventId: String?
        public var description: String?
        public var id: String?
        public var links: [Atlassian.Jira.TransitionLink]?
        public var name: String?
        @Named("toStatusReference")
        public var toStatusReference: String?
        @Named("transitionScreen")
        public var transitionScreen: Atlassian.Jira.PreviewRuleConfiguration?
        public var triggers: [Atlassian.Jira.PreviewTrigger]?
        public var type: Atlassian.Jira.TransitionPreview.TypeValue?
        public var validators: [Atlassian.Jira.PreviewRuleConfiguration?]?

        public init(
            actions: [Atlassian.Jira.PreviewRuleConfiguration?]? = nil,
            conditions: Atlassian.Jira.PreviewConditionGroupConfiguration? = nil,
            customIssueEventId: String? = nil,
            description: String? = nil,
            id: String? = nil,
            links: [Atlassian.Jira.TransitionLink]? = nil,
            name: String? = nil,
            toStatusReference: String? = nil,
            transitionScreen: Atlassian.Jira.PreviewRuleConfiguration? = nil,
            triggers: [Atlassian.Jira.PreviewTrigger]? = nil,
            type: Atlassian.Jira.TransitionPreview.TypeValue? = nil,
            validators: [Atlassian.Jira.PreviewRuleConfiguration?]? = nil
        ) {
            self.actions = actions
            self.conditions = conditions
            self.customIssueEventId = customIssueEventId
            self.description = description
            self.id = id
            self.links = links
            self.name = name
            self.toStatusReference = toStatusReference
            self.transitionScreen = transitionScreen
            self.triggers = triggers
            self.type = type
            self.validators = validators
        }
    }
}

extension Atlassian.Jira.TransitionPreview.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INITIAL": .initial
            case "GLOBAL": .global
            case "DIRECTED": .directed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initial: "INITIAL"
        case .global: "GLOBAL"
        case .directed: "DIRECTED"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.TransitionPreview {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initial
        case global
        case directed
        case other(String)
    }
}
