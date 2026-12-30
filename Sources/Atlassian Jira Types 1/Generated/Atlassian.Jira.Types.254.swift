public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIssueSourceResponse: Hashable, Sendable, JSON.Coded {
        public var type: Atlassian.Jira.GetIssueSourceResponse.TypeValue
        public var value: Int64

        public init(type: Atlassian.Jira.GetIssueSourceResponse.TypeValue, value: Int64) {
            self.type = type
            self.value = value
        }
    }
}

extension Atlassian.Jira.GetIssueSourceResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Board": .board
            case "Project": .project
            case "Filter": .filter
            case "Custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .board: "Board"
        case .project: "Project"
        case .filter: "Filter"
        case .custom: "Custom"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.GetIssueSourceResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case board
        case project
        case filter
        case custom
        case other(String)
    }
}
