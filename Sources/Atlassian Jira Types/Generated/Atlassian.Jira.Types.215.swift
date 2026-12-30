public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraRichTextField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        @Named("richText")
        public var richText: Atlassian.Jira.JiraRichTextInput

        public init(fieldId: String, richText: Atlassian.Jira.JiraRichTextInput) {
            self.fieldId = fieldId
            self.richText = richText
        }
    }
}
