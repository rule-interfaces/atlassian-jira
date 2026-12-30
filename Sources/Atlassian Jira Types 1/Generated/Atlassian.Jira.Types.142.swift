import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkAgentSessionOutcome: Hashable, Sendable, JSON.Coded {
        @Named("agentId")
        public var agentId: String?
        @Named("conversationId")
        public var conversationId: String?
        public var error: Atlassian.Jira.BulkAgentSessionItemError?
        @Named("issueId")
        public var issueId: String?
        @Named("requestId")
        public var requestId: String?
        public var result: Atlassian.Jira.BulkAgentSessionOutcome.Result?

        public init(
            agentId: String? = nil,
            conversationId: String? = nil,
            error: Atlassian.Jira.BulkAgentSessionItemError? = nil,
            issueId: String? = nil,
            requestId: String? = nil,
            result: Atlassian.Jira.BulkAgentSessionOutcome.Result? = nil
        ) {
            self.agentId = agentId
            self.conversationId = conversationId
            self.error = error
            self.issueId = issueId
            self.requestId = requestId
            self.result = result
        }
    }
}

extension Atlassian.Jira.BulkAgentSessionOutcome.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STARTED": .started
            case "ALREADY_STARTED": .alreadyStarted
            case "FAILED": .failed
            case "RATE_LIMITED": .rateLimited
            case "IN_DOUBT": .inDoubt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "STARTED"
        case .alreadyStarted: "ALREADY_STARTED"
        case .failed: "FAILED"
        case .rateLimited: "RATE_LIMITED"
        case .inDoubt: "IN_DOUBT"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.BulkAgentSessionOutcome {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case alreadyStarted
        case failed
        case rateLimited
        case inDoubt
        case other(String)
    }
}
