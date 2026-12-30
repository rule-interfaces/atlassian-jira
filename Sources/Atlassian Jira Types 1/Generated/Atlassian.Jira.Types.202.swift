import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueForgeNumberField: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        public var number: Double
        public var type: String

        public init(contextId: String, number: Double, type: String) {
            self.contextId = contextId
            self.number = number
            self.type = type
        }
    }
}
