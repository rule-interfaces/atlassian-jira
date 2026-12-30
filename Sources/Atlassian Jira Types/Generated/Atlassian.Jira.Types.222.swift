public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueChangeLog: Hashable, Sendable, JSON.Coded {
        @Named("changeHistories")
        public var changeHistories: [Atlassian.Jira.Changelog]?
        @Named("issueId")
        public var issueId: String?

        public init(changeHistories: [Atlassian.Jira.Changelog]? = nil, issueId: String? = nil) {
            self.changeHistories = changeHistories
            self.issueId = issueId
        }
    }
}
