public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionSearchWorkItemError: Hashable, Sendable, JSON.Coded {
        public var code: Atlassian.Jira.AgentSessionSearchWorkItemError.Code?
        public var message: String?

        public init(code: Atlassian.Jira.AgentSessionSearchWorkItemError.Code? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Atlassian.Jira.AgentSessionSearchWorkItemError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JIRA_WORK_ITEM_NOT_VISIBLE": .jiraWorkItemNotVisible
            case "INVALID_PAGING_OPTIONS": .invalidPagingOptions
            case "AGENT_SESSIONS_UNAVAILABLE": .agentSessionsUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jiraWorkItemNotVisible: "JIRA_WORK_ITEM_NOT_VISIBLE"
        case .invalidPagingOptions: "INVALID_PAGING_OPTIONS"
        case .agentSessionsUnavailable: "AGENT_SESSIONS_UNAVAILABLE"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.AgentSessionSearchWorkItemError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jiraWorkItemNotVisible
        case invalidPagingOptions
        case agentSessionsUnavailable
        case other(String)
    }
}
