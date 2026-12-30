public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var assignee: Atlassian.Jira.UserDetails?
        @Named("issueType")
        public var issueType: Atlassian.Jira.IssueTypeDetails?
        public var issuetype: Atlassian.Jira.IssueTypeDetails?
        public var priority: Atlassian.Jira.Priority?
        public var status: Atlassian.Jira.StatusDetails?
        public var summary: String?
        public var timetracking: Atlassian.Jira.TimeTrackingDetails?

        @inline(never)
        public init(
            assignee: Atlassian.Jira.UserDetails? = nil,
            issueType: Atlassian.Jira.IssueTypeDetails? = nil,
            issuetype: Atlassian.Jira.IssueTypeDetails? = nil,
            priority: Atlassian.Jira.Priority? = nil,
            status: Atlassian.Jira.StatusDetails? = nil,
            summary: String? = nil,
            timetracking: Atlassian.Jira.TimeTrackingDetails? = nil
        ) {
            self.assignee = assignee
            self.issueType = issueType
            self.issuetype = issuetype
            self.priority = priority
            self.status = status
            self.summary = summary
            self.timetracking = timetracking
        }
    }
}
