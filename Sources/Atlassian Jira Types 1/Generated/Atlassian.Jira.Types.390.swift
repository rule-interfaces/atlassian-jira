public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraExpressionsComplexityValue: Hashable, Sendable, JSON.Coded {
        public var limit: Int32
        public var value: Int32

        public init(limit: Int32, value: Int32) {
            self.limit = limit
            self.value = value
        }
    }
}
