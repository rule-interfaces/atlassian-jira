import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetExclusionRulesResponse: Hashable, Sendable, JSON.Coded {
        @Named("numberOfDaysToShowCompletedIssues")
        public var numberOfDaysToShowCompletedIssues: Int32
        @Named("issueIds")
        public var issueIds: [Int64]?
        @Named("issueTypeIds")
        public var issueTypeIds: [Int64]?
        @Named("releaseIds")
        public var releaseIds: [Int64]?
        @Named("workStatusCategoryIds")
        public var workStatusCategoryIds: [Int64]?
        @Named("workStatusIds")
        public var workStatusIds: [Int64]?

        public init(
            numberOfDaysToShowCompletedIssues: Int32,
            issueIds: [Int64]? = nil,
            issueTypeIds: [Int64]? = nil,
            releaseIds: [Int64]? = nil,
            workStatusCategoryIds: [Int64]? = nil,
            workStatusIds: [Int64]? = nil
        ) {
            self.numberOfDaysToShowCompletedIssues = numberOfDaysToShowCompletedIssues
            self.issueIds = issueIds
            self.issueTypeIds = issueTypeIds
            self.releaseIds = releaseIds
            self.workStatusCategoryIds = workStatusCategoryIds
            self.workStatusIds = workStatusIds
        }
    }
}
