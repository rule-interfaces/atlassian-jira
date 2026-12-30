import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueMultipleOption: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        @Named("optionIds")
        public var optionIds: [String]
        public var type: String

        public init(contextId: String, optionIds: [String], type: String) {
            self.contextId = contextId
            self.optionIds = optionIds
            self.type = type
        }
    }
}
