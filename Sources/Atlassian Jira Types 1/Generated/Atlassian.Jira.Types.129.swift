public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationOptionsForUpdate: Hashable, Sendable, JSON.Coded {
        public var levels: [Atlassian.Jira.ValidationOptionsForUpdate.Levels]?

        public init(levels: [Atlassian.Jira.ValidationOptionsForUpdate.Levels]? = nil) {
            self.levels = levels
        }
    }
}

extension Atlassian.Jira.ValidationOptionsForUpdate.Levels {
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

extension Atlassian.Jira.ValidationOptionsForUpdate {
    public enum Levels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warning
        case error
        case other(String)
    }
}
