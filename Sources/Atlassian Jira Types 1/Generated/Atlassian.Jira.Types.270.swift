public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkRedactionResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Atlassian.Jira.SingleRedactionResponse]

        public init(results: [Atlassian.Jira.SingleRedactionResponse]) {
            self.results = results
        }
    }
}
