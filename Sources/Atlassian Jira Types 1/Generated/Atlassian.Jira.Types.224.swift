public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionRepositorySelection: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String?
        @Named("messageId")
        public var messageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var repository: Atlassian.Jira.AgentSessionRepositoryChoice?
        public var status: Atlassian.Jira.AgentSessionRepositorySelection.Status?
        @Named("writeAccessVerified")
        public var writeAccessVerified: Bool?

        public init(
            invocationId: String? = nil,
            messageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            repository: Atlassian.Jira.AgentSessionRepositoryChoice? = nil,
            status: Atlassian.Jira.AgentSessionRepositorySelection.Status? = nil,
            writeAccessVerified: Bool? = nil
        ) {
            self.invocationId = invocationId
            self.messageId = messageId
            self.repository = repository
            self.status = status
            self.writeAccessVerified = writeAccessVerified
        }
    }
}

extension Atlassian.Jira.AgentSessionRepositorySelection.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "DENIED": .denied
            case "NOT_FOUND": .notFound
            case "UNAVAILABLE": .unavailable
            case "NOT_AVAILABLE": .notAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .denied: "DENIED"
        case .notFound: "NOT_FOUND"
        case .unavailable: "UNAVAILABLE"
        case .notAvailable: "NOT_AVAILABLE"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.AgentSessionRepositorySelection {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case denied
        case notFound
        case unavailable
        case notAvailable
        case other(String)
    }
}
