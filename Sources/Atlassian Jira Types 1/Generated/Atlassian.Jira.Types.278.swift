import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionUsageInCustomField: Hashable, Sendable, JSON.Coded {
        @Named("customFieldId")
        public var customFieldId: Int64?
        @Named("fieldName")
        public var fieldName: String?
        @Named("issueCountWithVersionInCustomField")
        public var issueCountWithVersionInCustomField: Int64?

        public init(customFieldId: Int64? = nil, fieldName: String? = nil, issueCountWithVersionInCustomField: Int64? = nil) {
            self.customFieldId = customFieldId
            self.fieldName = fieldName
            self.issueCountWithVersionInCustomField = issueCountWithVersionInCustomField
        }
    }
}
