import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultipleCustomFieldValuesUpdate: Hashable, Sendable, JSON.Coded {
        @Named("customField")
        public var customField: String
        @Named("issueIds")
        public var issueIds: [Int64]
        public var value: JSON

        public init(customField: String, issueIds: [Int64], value: JSON) {
            self.customField = customField
            self.issueIds = issueIds
            self.value = value
        }
    }
}
