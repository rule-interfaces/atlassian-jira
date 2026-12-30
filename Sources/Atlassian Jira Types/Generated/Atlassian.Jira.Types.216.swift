public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraSingleGroupPickerField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var group: Atlassian.Jira.JiraGroupInput

        public init(fieldId: String, group: Atlassian.Jira.JiraGroupInput) {
            self.fieldId = fieldId
            self.group = group
        }
    }
}
