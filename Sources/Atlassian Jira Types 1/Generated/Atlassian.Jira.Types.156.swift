public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyKey: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var `self`: String?

        public init(key: String? = nil, self _self: String? = nil) {
            self.key = key
            self.`self` = _self
        }
    }
}
