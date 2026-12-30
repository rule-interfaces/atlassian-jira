public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionRepositorySearch: Hashable, Sendable, JSON.Coded {
        public var status: Atlassian.Jira.AgentSessionRepositorySearch.Status?

        public init(status: Atlassian.Jira.AgentSessionRepositorySearch.Status? = nil) {
            self.status = status
        }
    }
}

extension Atlassian.Jira.AgentSessionRepositorySearch.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "INCOMPLETE": .incomplete
            case "NOT_AVAILABLE": .notAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .incomplete: "INCOMPLETE"
        case .notAvailable: "NOT_AVAILABLE"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.AgentSessionRepositorySearch {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case incomplete
        case notAvailable
        case other(String)
    }
}
