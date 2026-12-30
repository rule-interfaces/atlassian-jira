import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueForgeObjectField: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        public var type: String
        public var object: JSON?

        public init(contextId: String, type: String, object: JSON? = nil) {
            self.contextId = contextId
            self.type = type
            self.object = object
        }
    }
}
