import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraNumberField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var value: Double?

        public init(fieldId: String, value: Double? = nil) {
            self.fieldId = fieldId
            self.value = value
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueTypeField: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String

        public init(issueTypeId: String) {
            self.issueTypeId = issueTypeId
        }
    }
}
