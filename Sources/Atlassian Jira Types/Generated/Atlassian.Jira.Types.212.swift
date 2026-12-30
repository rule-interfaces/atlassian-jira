public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraMultipleSelectField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var options: [Atlassian.Jira.JiraSelectedOptionField]

        public init(fieldId: String, options: [Atlassian.Jira.JiraSelectedOptionField]) {
            self.fieldId = fieldId
            self.options = options
        }
    }
}
