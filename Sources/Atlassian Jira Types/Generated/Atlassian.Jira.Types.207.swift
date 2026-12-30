public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraDateField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var date: Atlassian.Jira.JiraDateInput?

        public init(fieldId: String, date: Atlassian.Jira.JiraDateInput? = nil) {
            self.fieldId = fieldId
            self.date = date
        }
    }
}
