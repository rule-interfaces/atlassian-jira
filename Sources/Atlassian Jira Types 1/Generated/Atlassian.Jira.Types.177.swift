import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueCascadingOption: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        @Named("optionId")
        public var optionId: String
        public var type: String
        @Named("cascadingOptionId")
        public var cascadingOptionId: String?

        public init(contextId: String, optionId: String, type: String, cascadingOptionId: String? = nil) {
            self.contextId = contextId
            self.optionId = optionId
            self.type = type
            self.cascadingOptionId = cascadingOptionId
        }
    }
}
