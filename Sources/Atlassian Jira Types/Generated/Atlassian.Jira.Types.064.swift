public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuePickerSuggestions: Hashable, Sendable, JSON.Coded {
        public var sections: [Atlassian.Jira.IssuePickerSuggestionsIssueType]?

        public init(sections: [Atlassian.Jira.IssuePickerSuggestionsIssueType]? = nil) {
            self.sections = sections
        }
    }
}
