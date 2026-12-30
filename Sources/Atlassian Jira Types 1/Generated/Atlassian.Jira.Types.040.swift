import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldOptionCreate: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var disabled: Bool?
        @Named("optionId")
        public var optionId: String?

        public init(value: String, disabled: Bool? = nil, optionId: String? = nil) {
            self.value = value
            self.disabled = disabled
            self.optionId = optionId
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldCreatedContextOptionsList: Hashable, Sendable, JSON.Coded {
        public var options: [Atlassian.Jira.CustomFieldContextOption]?

        public init(options: [Atlassian.Jira.CustomFieldContextOption]? = nil) {
            self.options = options
        }
    }
}
