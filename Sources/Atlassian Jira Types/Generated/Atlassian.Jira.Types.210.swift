public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraMultipleGroupPickerField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var groups: [Atlassian.Jira.JiraGroupInput]

        public init(fieldId: String, groups: [Atlassian.Jira.JiraGroupInput]) {
            self.fieldId = fieldId
            self.groups = groups
        }
    }
}
