public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkAgentSessionInvocation: Hashable, Sendable, JSON.Coded {
        @Named("agentId")
        public var agentId: String
        @Named("issueId")
        public var issueId: String
        @Named("requestId")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("userPrompt")
        public var userPrompt: String?

        public init(agentId: String, issueId: String, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, userPrompt: String? = nil) {
            self.agentId = agentId
            self.issueId = issueId
            self.requestId = requestId
            self.userPrompt = userPrompt
        }
    }
}
