public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraSingleVersionPickerField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var version: Atlassian.Jira.JiraVersionField

        public init(fieldId: String, version: Atlassian.Jira.JiraVersionField) {
            self.fieldId = fieldId
            self.version = version
        }
    }
}
