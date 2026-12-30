public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ColumnItem: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var value: String?

        public init(label: String? = nil, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}
