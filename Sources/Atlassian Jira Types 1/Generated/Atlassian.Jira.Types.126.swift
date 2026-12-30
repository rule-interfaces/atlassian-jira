public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationOptionsForCreate: Hashable, Sendable, JSON.Coded {
        public var levels: [Atlassian.Jira.ValidationOptionsForCreate.Levels]?

        public init(levels: [Atlassian.Jira.ValidationOptionsForCreate.Levels]? = nil) {
            self.levels = levels
        }
    }
}

extension Atlassian.Jira.ValidationOptionsForCreate.Levels {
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

extension Atlassian.Jira.ValidationOptionsForCreate {
    public enum Levels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warning
        case error
        case other(String)
    }
}
