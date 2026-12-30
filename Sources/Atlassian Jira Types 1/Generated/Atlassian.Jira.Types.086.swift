import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateExclusionRulesRequest: Hashable, Sendable, JSON.Coded {
        @Named("issueIds")
        public var issueIds: [Int64]?
        @Named("issueTypeIds")
        public var issueTypeIds: [Int64]?
        @Named("numberOfDaysToShowCompletedIssues")
        public var numberOfDaysToShowCompletedIssues: Int32?
        @Named("releaseIds")
        public var releaseIds: [Int64]?
        @Named("workStatusCategoryIds")
        public var workStatusCategoryIds: [Int64]?
        @Named("workStatusIds")
        public var workStatusIds: [Int64]?

        public init(
            issueIds: [Int64]? = nil,
            issueTypeIds: [Int64]? = nil,
            numberOfDaysToShowCompletedIssues: Int32? = nil,
            releaseIds: [Int64]? = nil,
            workStatusCategoryIds: [Int64]? = nil,
            workStatusIds: [Int64]? = nil
        ) {
            self.issueIds = issueIds
            self.issueTypeIds = issueTypeIds
            self.numberOfDaysToShowCompletedIssues = numberOfDaysToShowCompletedIssues
            self.releaseIds = releaseIds
            self.workStatusCategoryIds = workStatusCategoryIds
            self.workStatusIds = workStatusIds
        }
    }
}
