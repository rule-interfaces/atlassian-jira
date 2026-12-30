import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangedValue: Hashable, Sendable, JSON.Coded {
        @Named("changedFrom")
        public var changedFrom: String?
        @Named("changedTo")
        public var changedTo: String?
        @Named("fieldName")
        public var fieldName: String?

        public init(changedFrom: String? = nil, changedTo: String? = nil, fieldName: String? = nil) {
            self.changedFrom = changedFrom
            self.changedTo = changedTo
            self.fieldName = fieldName
        }
    }
}
