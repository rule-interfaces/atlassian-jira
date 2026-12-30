public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JQLCountResults: Hashable, Sendable, JSON.Coded {
        public var count: Int64?

        public init(count: Int64? = nil) {
            self.count = count
        }
    }
}
