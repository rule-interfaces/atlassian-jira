import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JexpJqlIssues: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        public var query: String?
        @Named("startAt")
        public var startAt: Int64?
        public var validation: Atlassian.Jira.JexpJqlIssues.Validation?

        public init(maxResults: Int32? = nil, query: String? = nil, startAt: Int64? = nil, validation: Atlassian.Jira.JexpJqlIssues.Validation? = nil) {
            self.maxResults = maxResults
            self.query = query
            self.startAt = startAt
            self.validation = validation
        }
    }
}

extension Atlassian.Jira.JexpJqlIssues.Validation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "warn": .warn
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .warn: "warn"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.JexpJqlIssues {
    public enum Validation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case warn
        case none
        case other(String)
    }
}
