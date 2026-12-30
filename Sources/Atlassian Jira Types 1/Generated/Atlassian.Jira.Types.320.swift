public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraExpressionValidationError: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var type: Atlassian.Jira.JiraExpressionValidationError.TypeValue
        public var column: Int32?
        public var expression: String?
        public var line: Int32?

        public init(message: String, type: Atlassian.Jira.JiraExpressionValidationError.TypeValue, column: Int32? = nil, expression: String? = nil, line: Int32? = nil) {
            self.message = message
            self.type = type
            self.column = column
            self.expression = expression
            self.line = line
        }
    }
}

extension Atlassian.Jira.JiraExpressionValidationError.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "syntax": .syntax
            case "type": .type
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .syntax: "syntax"
        case .type: "type"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Atlassian.Jira.JiraExpressionValidationError {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case syntax
        case type
        case other
        case otherValue(String)
    }
}
