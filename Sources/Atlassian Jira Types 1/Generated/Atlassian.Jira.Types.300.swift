public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionSummary: Hashable, Sendable, JSON.Coded {
        @Named("agentId")
        public var agentId: String?
        @Named("agentName")
        public var agentName: String?
        @Named("canStop")
        public var canStop: Bool?
        @Named("conversationId")
        public var conversationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("lastStateChangeAt")
        public var lastStateChangeAt: String?
        @Named("startedAt")
        public var startedAt: String?
        @Named("startedByAccountId")
        public var startedByAccountId: String?
        @Named("startedByYou")
        public var startedByYou: Bool?
        public var state: String?

        public init(
            agentId: String? = nil,
            agentName: String? = nil,
            canStop: Bool? = nil,
            conversationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastStateChangeAt: String? = nil,
            startedAt: String? = nil,
            startedByAccountId: String? = nil,
            startedByYou: Bool? = nil,
            state: String? = nil
        ) {
            self.agentId = agentId
            self.agentName = agentName
            self.canStop = canStop
            self.conversationId = conversationId
            self.lastStateChangeAt = lastStateChangeAt
            self.startedAt = startedAt
            self.startedByAccountId = startedByAccountId
            self.startedByYou = startedByYou
            self.state = state
        }
    }
}
