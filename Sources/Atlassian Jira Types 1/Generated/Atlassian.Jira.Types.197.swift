import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueForgeMultiStringField: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        public var type: String
        public var values: [String]?

        public init(contextId: String, type: String, values: [String]? = nil) {
            self.contextId = contextId
            self.type = type
            self.values = values
        }
    }
}
