public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transition: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var from: [String]
        public var id: String
        public var name: String
        public var to: String
        public var type: Atlassian.Jira.Transition.TypeValue
        public var properties: [String: JSON]?
        public var rules: Atlassian.Jira.WorkflowRules?
        public var screen: Atlassian.Jira.TransitionScreenDetails?

        public init(
            description: String,
            from: [String],
            id: String,
            name: String,
            to: String,
            type: Atlassian.Jira.Transition.TypeValue,
            properties: [String: JSON]? = nil,
            rules: Atlassian.Jira.WorkflowRules? = nil,
            screen: Atlassian.Jira.TransitionScreenDetails? = nil
        ) {
            self.description = description
            self.from = from
            self.id = id
            self.name = name
            self.to = to
            self.type = type
            self.properties = properties
            self.rules = rules
            self.screen = screen
        }
    }
}

extension Atlassian.Jira.Transition.TypeValue {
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

extension Atlassian.Jira.Transition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case initial
        case directed
        case other(String)
    }
}
