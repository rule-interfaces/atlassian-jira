import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeTrackingDetails: Hashable, Sendable, JSON.Coded {
        @Named("originalEstimate")
        public var originalEstimate: String?
        @Named("originalEstimateSeconds")
        public var originalEstimateSeconds: Int64?
        @Named("remainingEstimate")
        public var remainingEstimate: String?
        @Named("remainingEstimateSeconds")
        public var remainingEstimateSeconds: Int64?
        @Named("timeSpent")
        public var timeSpent: String?
        @Named("timeSpentSeconds")
        public var timeSpentSeconds: Int64?

        public init(
            originalEstimate: String? = nil,
            originalEstimateSeconds: Int64? = nil,
            remainingEstimate: String? = nil,
            remainingEstimateSeconds: Int64? = nil,
            timeSpent: String? = nil,
            timeSpentSeconds: Int64? = nil
        ) {
            self.originalEstimate = originalEstimate
            self.originalEstimateSeconds = originalEstimateSeconds
            self.remainingEstimate = remainingEstimate
            self.remainingEstimateSeconds = remainingEstimateSeconds
            self.timeSpent = timeSpent
            self.timeSpentSeconds = timeSpentSeconds
        }
    }
}
