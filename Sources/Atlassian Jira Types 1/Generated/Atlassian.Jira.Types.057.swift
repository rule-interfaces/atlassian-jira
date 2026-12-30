import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLimitReportResponse: Hashable, Sendable, JSON.Coded {
        @Named("entitiesBreachingLimit")
        public var entitiesBreachingLimit: [String: [String: [Int64]]]?
        @Named("issuesApproachingLimit")
        public var issuesApproachingLimit: [String: [String: Int64]]?
        @Named("issuesBreachingLimit")
        public var issuesBreachingLimit: [String: [String: Int64]]?
        public var limits: [String: Int32]?

        public init(
            entitiesBreachingLimit: [String: [String: [Int64]]]? = nil,
            issuesApproachingLimit: [String: [String: Int64]]? = nil,
            issuesBreachingLimit: [String: [String: Int64]]? = nil,
            limits: [String: Int32]? = nil
        ) {
            self.entitiesBreachingLimit = entitiesBreachingLimit
            self.issuesApproachingLimit = issuesApproachingLimit
            self.issuesBreachingLimit = issuesBreachingLimit
            self.limits = limits
        }
    }
}
