import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldConfigurationToIssueTypeMapping: Hashable, Sendable, JSON.Coded {
        @Named("fieldConfigurationId")
        public var fieldConfigurationId: String
        @Named("issueTypeId")
        public var issueTypeId: String

        public init(fieldConfigurationId: String, issueTypeId: String) {
            self.fieldConfigurationId = fieldConfigurationId
            self.issueTypeId = issueTypeId
        }
    }
}
