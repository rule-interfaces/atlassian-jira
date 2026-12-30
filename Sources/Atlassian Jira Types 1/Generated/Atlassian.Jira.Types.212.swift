import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldConfigurationIssueTypeItem: Hashable, Sendable, JSON.Coded {
        @Named("fieldConfigurationId")
        public var fieldConfigurationId: String
        @Named("fieldConfigurationSchemeId")
        public var fieldConfigurationSchemeId: String
        @Named("issueTypeId")
        public var issueTypeId: String

        public init(fieldConfigurationId: String, fieldConfigurationSchemeId: String, issueTypeId: String) {
            self.fieldConfigurationId = fieldConfigurationId
            self.fieldConfigurationSchemeId = fieldConfigurationSchemeId
            self.issueTypeId = issueTypeId
        }
    }
}
