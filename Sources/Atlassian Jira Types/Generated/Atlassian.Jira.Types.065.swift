public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionRepositories: Hashable, Sendable, JSON.Coded {
        public var agent: Atlassian.Jira.AgentSessionRepositoriesAgent?
        @Named("conversationId")
        public var conversationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("conversationSnapshot")
        public var conversationSnapshot: Atlassian.Jira.AgentSessionRepositories.ConversationSnapshot?
        @Named("issueId")
        public var issueId: String?
        @Named("issueKey")
        public var issueKey: String?
        @Named("pendingInteraction")
        public var pendingInteraction: Atlassian.Jira.AgentSessionPendingInteraction?
        @Named("repositorySearch")
        public var repositorySearch: Atlassian.Jira.AgentSessionRepositorySearch?
        @Named("repositorySelection")
        public var repositorySelection: Atlassian.Jira.AgentSessionRepositorySelection?
        public var state: String?
        @Named("stateSource")
        public var stateSource: Atlassian.Jira.AgentSessionRepositories.StateSource?

        public init(
            agent: Atlassian.Jira.AgentSessionRepositoriesAgent? = nil,
            conversationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            conversationSnapshot: Atlassian.Jira.AgentSessionRepositories.ConversationSnapshot? = nil,
            issueId: String? = nil,
            issueKey: String? = nil,
            pendingInteraction: Atlassian.Jira.AgentSessionPendingInteraction? = nil,
            repositorySearch: Atlassian.Jira.AgentSessionRepositorySearch? = nil,
            repositorySelection: Atlassian.Jira.AgentSessionRepositorySelection? = nil,
            state: String? = nil,
            stateSource: Atlassian.Jira.AgentSessionRepositories.StateSource? = nil
        ) {
            self.agent = agent
            self.conversationId = conversationId
            self.conversationSnapshot = conversationSnapshot
            self.issueId = issueId
            self.issueKey = issueKey
            self.pendingInteraction = pendingInteraction
            self.repositorySearch = repositorySearch
            self.repositorySelection = repositorySelection
            self.state = state
            self.stateSource = stateSource
        }
    }
}

extension Atlassian.Jira.AgentSessionRepositories.ConversationSnapshot {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AVAILABLE": .available
            case "NOT_AVAILABLE": .notAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "AVAILABLE"
        case .notAvailable: "NOT_AVAILABLE"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.AgentSessionRepositories.StateSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONVERSATION": .conversation
            case "ASSOCIATION": .association
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversation: "CONVERSATION"
        case .association: "ASSOCIATION"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.AgentSessionRepositories {
    public enum ConversationSnapshot: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case notAvailable
        case other(String)
    }
}

extension Atlassian.Jira.AgentSessionRepositories {
    public enum StateSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case association
        case other(String)
    }
}
