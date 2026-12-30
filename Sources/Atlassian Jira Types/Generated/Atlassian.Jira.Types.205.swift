public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraCascadingSelectField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        @Named("parentOptionValue")
        public var parentOptionValue: Atlassian.Jira.JiraSelectedOptionField
        @Named("childOptionValue")
        public var childOptionValue: Atlassian.Jira.JiraSelectedOptionField?

        public init(fieldId: String, parentOptionValue: Atlassian.Jira.JiraSelectedOptionField, childOptionValue: Atlassian.Jira.JiraSelectedOptionField? = nil) {
            self.fieldId = fieldId
            self.parentOptionValue = parentOptionValue
            self.childOptionValue = childOptionValue
        }
    }
}
