public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkAgentSessionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("alreadyStartedCount")
        public var alreadyStartedCount: Int32?
        @Named("failedCount")
        public var failedCount: Int32?
        @Named("rateLimitedCount")
        public var rateLimitedCount: Int32?
        public var results: [Atlassian.Jira.BulkAgentSessionOutcome]?
        @Named("startedCount")
        public var startedCount: Int32?
        public var success: Bool?

        public init(
            alreadyStartedCount: Int32? = nil,
            failedCount: Int32? = nil,
            rateLimitedCount: Int32? = nil,
            results: [Atlassian.Jira.BulkAgentSessionOutcome]? = nil,
            startedCount: Int32? = nil,
            success: Bool? = nil
        ) {
            self.alreadyStartedCount = alreadyStartedCount
            self.failedCount = failedCount
            self.rateLimitedCount = rateLimitedCount
            self.results = results
            self.startedCount = startedCount
            self.success = success
        }
    }
}
