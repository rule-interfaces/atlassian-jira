import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JExpEvaluateIssuesJqlMetaData: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String
        @Named("isLast")
        public var isLast: Bool?

        public init(nextPageToken: String, isLast: Bool? = nil) {
            self.nextPageToken = nextPageToken
            self.isLast = isLast
        }
    }
}
