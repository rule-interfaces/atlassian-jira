import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JexpEvaluateCtxJqlIssues: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var query: String?

        public init(maxResults: Int32? = nil, nextPageToken: String? = nil, query: String? = nil) {
            self.maxResults = maxResults
            self.nextPageToken = nextPageToken
            self.query = query
        }
    }
}
