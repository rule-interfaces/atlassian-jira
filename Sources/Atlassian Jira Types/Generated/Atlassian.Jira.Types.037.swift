public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextDefaultValueUpdate: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: Int64
        @Named("defaultValues")
        public var defaultValues: [Atlassian.Jira.IssueTypeDefaultValueUpdate]
        public var mode: Atlassian.Jira.ContextDefaultValueUpdate.Mode?

        public init(contextId: Int64, defaultValues: [Atlassian.Jira.IssueTypeDefaultValueUpdate], mode: Atlassian.Jira.ContextDefaultValueUpdate.Mode? = nil) {
            self.contextId = contextId
            self.defaultValues = defaultValues
            self.mode = mode
        }
    }
}

extension Atlassian.Jira.ContextDefaultValueUpdate.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merge": .merge
            case "replace": .replace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merge: "merge"
        case .replace: "replace"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ContextDefaultValueUpdate {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case replace
        case other(String)
    }
}
