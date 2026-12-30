import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkAgentSessionItemError: Hashable, Sendable, JSON.Coded {
        public var message: String?
        @Named("statusCode")
        public var statusCode: Int32?
        public var type: Atlassian.Jira.BulkAgentSessionItemError.TypeValue?

        public init(message: String? = nil, statusCode: Int32? = nil, type: Atlassian.Jira.BulkAgentSessionItemError.TypeValue? = nil) {
            self.message = message
            self.statusCode = statusCode
            self.type = type
        }
    }
}

extension Atlassian.Jira.BulkAgentSessionItemError.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AGENT_NOT_ASSIGNABLE": .agentNotAssignable
            case "AGENT_NOT_FOUND": .agentNotFound
            case "INVALID_REQUEST_ID": .invalidRequestId
            case "ISSUE_NOT_FOUND": .issueNotFound
            case "IDEMPOTENCY_CONFLICT": .idempotencyConflict
            case "ISSUE_VERSION_MISSING": .issueVersionMissing
            case "ISSUE_ACCESS_DENIED": .issueAccessDenied
            case "RATE_LIMITED": .rateLimited
            case "CONCURRENCY_SATURATED": .concurrencySaturated
            case "AGENT_TRIGGER_FAILED": .agentTriggerFailed
            case "IDEMPOTENCY_ERROR": .idempotencyError
            case "PRIOR_ATTEMPT_FAILED": .priorAttemptFailed
            case "SESSION_NOT_STARTED": .sessionNotStarted
            case "IN_DOUBT": .inDoubt
            case "UNEXPECTED_ERROR": .unexpectedError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentNotAssignable: "AGENT_NOT_ASSIGNABLE"
        case .agentNotFound: "AGENT_NOT_FOUND"
        case .invalidRequestId: "INVALID_REQUEST_ID"
        case .issueNotFound: "ISSUE_NOT_FOUND"
        case .idempotencyConflict: "IDEMPOTENCY_CONFLICT"
        case .issueVersionMissing: "ISSUE_VERSION_MISSING"
        case .issueAccessDenied: "ISSUE_ACCESS_DENIED"
        case .rateLimited: "RATE_LIMITED"
        case .concurrencySaturated: "CONCURRENCY_SATURATED"
        case .agentTriggerFailed: "AGENT_TRIGGER_FAILED"
        case .idempotencyError: "IDEMPOTENCY_ERROR"
        case .priorAttemptFailed: "PRIOR_ATTEMPT_FAILED"
        case .sessionNotStarted: "SESSION_NOT_STARTED"
        case .inDoubt: "IN_DOUBT"
        case .unexpectedError: "UNEXPECTED_ERROR"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.BulkAgentSessionItemError {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentNotAssignable
        case agentNotFound
        case invalidRequestId
        case issueNotFound
        case idempotencyConflict
        case issueVersionMissing
        case issueAccessDenied
        case rateLimited
        case concurrencySaturated
        case agentTriggerFailed
        case idempotencyError
        case priorAttemptFailed
        case sessionNotStarted
        case inDoubt
        case unexpectedError
        case other(String)
    }
}
