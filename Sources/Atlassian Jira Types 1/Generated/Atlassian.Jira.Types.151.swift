import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraSingleLineTextField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var text: String

        public init(fieldId: String, text: String) {
            self.fieldId = fieldId
            self.text = text
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraStatusInput: Hashable, Sendable, JSON.Coded {
        @Named("statusId")
        public var statusId: String

        public init(statusId: String) {
            self.statusId = statusId
        }
    }
}
