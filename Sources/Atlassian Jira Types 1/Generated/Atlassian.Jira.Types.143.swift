import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionSearchWorkItemResult: Hashable, Sendable, JSON.Coded {
        public var error: Atlassian.Jira.AgentSessionSearchWorkItemError?
        @Named("issueIdOrKey")
        public var issueIdOrKey: String?
        @Named("nextCursor")
        public var nextCursor: String?
        public var sessions: [Atlassian.Jira.AgentSessionSummary?]?

        public init(error: Atlassian.Jira.AgentSessionSearchWorkItemError? = nil, issueIdOrKey: String? = nil, nextCursor: String? = nil, sessions: [Atlassian.Jira.AgentSessionSummary?]? = nil) {
            self.error = error
            self.issueIdOrKey = issueIdOrKey
            self.nextCursor = nextCursor
            self.sessions = sessions
        }
    }
}
