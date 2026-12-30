public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraSingleSelectField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var option: Atlassian.Jira.JiraSelectedOptionField

        public init(fieldId: String, option: Atlassian.Jira.JiraSelectedOptionField) {
            self.fieldId = fieldId
            self.option = option
        }
    }
}
