public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraMultipleSelectUserPickerField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var users: [Atlassian.Jira.JiraUserField]?

        public init(fieldId: String, users: [Atlassian.Jira.JiraUserField]? = nil) {
            self.fieldId = fieldId
            self.users = users
        }
    }
}
