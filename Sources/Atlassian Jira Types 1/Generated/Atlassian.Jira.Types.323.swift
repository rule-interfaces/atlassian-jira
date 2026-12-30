public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonContextVariable: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: JSON?

        public init(type: String, value: JSON? = nil) {
            self.type = type
            self.value = value
        }
    }
}
