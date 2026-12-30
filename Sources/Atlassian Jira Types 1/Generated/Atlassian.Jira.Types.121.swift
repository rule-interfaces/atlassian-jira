import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldReplacement: Hashable, Sendable, JSON.Coded {
        @Named("customFieldId")
        public var customFieldId: Int64?
        @Named("moveTo")
        public var moveTo: Int64?

        public init(customFieldId: Int64? = nil, moveTo: Int64? = nil) {
            self.customFieldId = customFieldId
            self.moveTo = moveTo
        }
    }
}
