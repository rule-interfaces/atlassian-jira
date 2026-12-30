public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTransitions: Hashable, Sendable, JSON.Coded {
        public var actions: [Atlassian.Jira.WorkflowRuleConfiguration?]?
        public var conditions: Atlassian.Jira.ConditionGroupConfiguration?
        @Named("customIssueEventId")
        public var customIssueEventId: String?
        public var description: String?
        public var id: String?
        public var links: [Atlassian.Jira.WorkflowTransitionLinks?]?
        public var name: String?
        public var properties: [String: String]?
        @Named("toStatusReference")
        public var toStatusReference: String?
        @Named("transitionScreen")
        public var transitionScreen: Atlassian.Jira.WorkflowRuleConfiguration?
        public var triggers: [Atlassian.Jira.WorkflowTrigger]?
        public var type: Atlassian.Jira.WorkflowTransitions.TypeValue?
        public var validators: [Atlassian.Jira.WorkflowRuleConfiguration?]?

        public init(
            actions: [Atlassian.Jira.WorkflowRuleConfiguration?]? = nil,
            conditions: Atlassian.Jira.ConditionGroupConfiguration? = nil,
            customIssueEventId: String? = nil,
            description: String? = nil,
            id: String? = nil,
            links: [Atlassian.Jira.WorkflowTransitionLinks?]? = nil,
            name: String? = nil,
            properties: [String: String]? = nil,
            toStatusReference: String? = nil,
            transitionScreen: Atlassian.Jira.WorkflowRuleConfiguration? = nil,
            triggers: [Atlassian.Jira.WorkflowTrigger]? = nil,
            type: Atlassian.Jira.WorkflowTransitions.TypeValue? = nil,
            validators: [Atlassian.Jira.WorkflowRuleConfiguration?]? = nil
        ) {
            self.actions = actions
            self.conditions = conditions
            self.customIssueEventId = customIssueEventId
            self.description = description
            self.id = id
            self.links = links
            self.name = name
            self.properties = properties
            self.toStatusReference = toStatusReference
            self.transitionScreen = transitionScreen
            self.triggers = triggers
            self.type = type
            self.validators = validators
        }
    }
}

extension Atlassian.Jira.WorkflowTransitions.TypeValue {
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

extension Atlassian.Jira.WorkflowTransitions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initial
        case global
        case directed
        case other(String)
    }
}
