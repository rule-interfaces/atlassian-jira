public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowValidationError: Hashable, Sendable, JSON.Coded {
        @Named("additionalDetails")
        public var additionalDetails: String?
        public var code: String?
        @Named("elementReference")
        public var elementReference: Atlassian.Jira.WorkflowElementReference?
        public var level: Atlassian.Jira.WorkflowValidationError.Level?
        public var message: String?
        public var type: Atlassian.Jira.WorkflowValidationError.TypeValue?

        public init(
            additionalDetails: String? = nil,
            code: String? = nil,
            elementReference: Atlassian.Jira.WorkflowElementReference? = nil,
            level: Atlassian.Jira.WorkflowValidationError.Level? = nil,
            message: String? = nil,
            type: Atlassian.Jira.WorkflowValidationError.TypeValue? = nil
        ) {
            self.additionalDetails = additionalDetails
            self.code = code
            self.elementReference = elementReference
            self.level = level
            self.message = message
            self.type = type
        }
    }
}

extension Atlassian.Jira.WorkflowValidationError.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WARNING": .warning
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .warning: "WARNING"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.WorkflowValidationError.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RULE": .rule
            case "STATUS": .status
            case "STATUS_LAYOUT": .statusLayout
            case "STATUS_PROPERTY": .statusProperty
            case "WORKFLOW": .workflow
            case "TRANSITION": .transition
            case "TRANSITION_PROPERTY": .transitionProperty
            case "SCOPE": .scope
            case "STATUS_MAPPING": .statusMapping
            case "TRIGGER": .trigger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rule: "RULE"
        case .status: "STATUS"
        case .statusLayout: "STATUS_LAYOUT"
        case .statusProperty: "STATUS_PROPERTY"
        case .workflow: "WORKFLOW"
        case .transition: "TRANSITION"
        case .transitionProperty: "TRANSITION_PROPERTY"
        case .scope: "SCOPE"
        case .statusMapping: "STATUS_MAPPING"
        case .trigger: "TRIGGER"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.WorkflowValidationError {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warning
        case error
        case other(String)
    }
}

extension Atlassian.Jira.WorkflowValidationError {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rule
        case status
        case statusLayout
        case statusProperty
        case workflow
        case transition
        case transitionProperty
        case scope
        case statusMapping
        case trigger
        case other(String)
    }
}
