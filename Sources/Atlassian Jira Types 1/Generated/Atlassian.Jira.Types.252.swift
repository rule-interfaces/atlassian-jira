import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCustomFieldResponse: Hashable, Sendable, JSON.Coded {
        @Named("customFieldId")
        public var customFieldId: Int64
        public var filter: Bool?

        public init(customFieldId: Int64, filter: Bool? = nil) {
            self.customFieldId = customFieldId
            self.filter = filter
        }
    }
}
