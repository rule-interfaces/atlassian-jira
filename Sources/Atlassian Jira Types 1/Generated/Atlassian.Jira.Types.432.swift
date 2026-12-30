public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TabPayload: Hashable, Sendable, JSON.Coded {
        public var fields: [String]?
        public var name: String?

        public init(fields: [String]? = nil, name: String? = nil) {
            self.fields = fields
            self.name = name
        }
    }
}
