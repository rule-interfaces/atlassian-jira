public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultWorkflowEditorResponse: Hashable, Sendable, JSON.Coded {
        public var value: Atlassian.Jira.DefaultWorkflowEditorResponse.Value?

        public init(value: Atlassian.Jira.DefaultWorkflowEditorResponse.Value? = nil) {
            self.value = value
        }
    }
}

extension Atlassian.Jira.DefaultWorkflowEditorResponse.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NEW": .new
            case "LEGACY": .legacy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "NEW"
        case .legacy: "LEGACY"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.DefaultWorkflowEditorResponse {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case legacy
        case other(String)
    }
}
