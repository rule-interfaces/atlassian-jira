public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldLayoutConfiguration: Hashable, Sendable, JSON.Coded {
        public var field: Bool?
        public var pcri: String?
        public var required: Bool?

        public init(field: Bool? = nil, pcri: String? = nil, required: Bool? = nil) {
            self.field = field
            self.pcri = pcri
            self.required = required
        }
    }
}
