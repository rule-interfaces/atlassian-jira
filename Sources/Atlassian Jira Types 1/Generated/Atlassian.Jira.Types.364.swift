public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchWarningLimitDetails: Hashable, Sendable, JSON.Coded {
        public var actual: Int64?
        public var arguments: String?
        public var clause: String?
        public var limit: Int64?

        public init(actual: Int64? = nil, arguments: String? = nil, clause: String? = nil, limit: Int64? = nil) {
            self.actual = actual
            self.arguments = arguments
            self.clause = clause
            self.limit = limit
        }
    }
}
