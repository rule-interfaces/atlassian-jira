public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraColorField: Hashable, Sendable, JSON.Coded {
        public var color: Atlassian.Jira.JiraColorInput
        @Named("fieldId")
        public var fieldId: String

        public init(color: Atlassian.Jira.JiraColorInput, fieldId: String) {
            self.color = color
            self.fieldId = fieldId
        }
    }
}
