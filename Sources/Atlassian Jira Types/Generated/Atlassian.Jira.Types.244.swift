public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuePickerSuggestionsIssueType: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var issues: [Atlassian.Jira.SuggestedIssue]?
        public var label: String?
        public var msg: String?
        public var sub: String?

        public init(id: String? = nil, issues: [Atlassian.Jira.SuggestedIssue]? = nil, label: String? = nil, msg: String? = nil, sub: String? = nil) {
            self.id = id
            self.issues = issues
            self.label = label
            self.msg = msg
            self.sub = sub
        }
    }
}
