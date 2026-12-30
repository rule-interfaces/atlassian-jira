import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesJqlMetaData: Hashable, Sendable, JSON.Coded {
        public var count: Int32
        @Named("maxResults")
        public var maxResults: Int32
        @Named("startAt")
        public var startAt: Int64
        @Named("totalCount")
        public var totalCount: Int64
        @Named("validationWarnings")
        public var validationWarnings: [String]?

        public init(count: Int32, maxResults: Int32, startAt: Int64, totalCount: Int64, validationWarnings: [String]? = nil) {
            self.count = count
            self.maxResults = maxResults
            self.startAt = startAt
            self.totalCount = totalCount
            self.validationWarnings = validationWarnings
        }
    }
}
