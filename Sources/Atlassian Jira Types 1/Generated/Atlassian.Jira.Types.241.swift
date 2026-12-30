import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JQLQueryWithUnknownUsers: Hashable, Sendable, JSON.Coded {
        @Named("convertedQuery")
        public var convertedQuery: String?
        @Named("originalQuery")
        public var originalQuery: String?

        public init(convertedQuery: String? = nil, originalQuery: String? = nil) {
            self.convertedQuery = convertedQuery
            self.originalQuery = originalQuery
        }
    }
}
