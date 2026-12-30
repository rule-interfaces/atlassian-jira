import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionSearchWorkItem: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        @Named("issueIdOrKey")
        public var issueIdOrKey: String?
        public var limit: Int32?

        public init(cursor: String? = nil, issueIdOrKey: String? = nil, limit: Int32? = nil) {
            self.cursor = cursor
            self.issueIdOrKey = issueIdOrKey
            self.limit = limit
        }
    }
}
