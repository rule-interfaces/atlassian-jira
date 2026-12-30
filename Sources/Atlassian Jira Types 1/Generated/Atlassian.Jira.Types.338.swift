import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeDetails: Hashable, Sendable, JSON.Coded {
        public var field: String?
        @Named("fieldId")
        public var fieldId: String?
        public var fieldtype: String?
        public var from: String?
        @Named("fromString")
        public var fromString: String?
        public var to: String?
        @Named("toString")
        public var toString: String?

        public init(field: String? = nil, fieldId: String? = nil, fieldtype: String? = nil, from: String? = nil, fromString: String? = nil, to: String? = nil, toString: String? = nil) {
            self.field = field
            self.fieldId = fieldId
            self.fieldtype = fieldtype
            self.from = from
            self.fromString = fromString
            self.to = to
            self.toString = toString
        }
    }
}
