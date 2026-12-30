import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextOption: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var value: String
        public var disabled: Bool?
        @Named("optionId")
        public var optionId: String?

        public init(id: String, value: String, disabled: Bool? = nil, optionId: String? = nil) {
            self.id = id
            self.value = value
            self.disabled = disabled
            self.optionId = optionId
        }
    }
}
