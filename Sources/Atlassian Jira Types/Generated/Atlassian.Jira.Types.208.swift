public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraDateTimeField: Hashable, Sendable, JSON.Coded {
        @Named("dateTime")
        public var dateTime: Atlassian.Jira.JiraDateTimeInput
        @Named("fieldId")
        public var fieldId: String

        public init(dateTime: Atlassian.Jira.JiraDateTimeInput, fieldId: String) {
            self.dateTime = dateTime
            self.fieldId = fieldId
        }
    }
}
