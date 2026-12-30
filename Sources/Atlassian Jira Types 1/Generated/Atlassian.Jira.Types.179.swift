import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueSingleOption: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        @Named("optionId")
        public var optionId: String
        public var type: String

        public init(contextId: String, optionId: String, type: String) {
            self.contextId = contextId
            self.optionId = optionId
            self.type = type
        }
    }
}
