public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusProjectIssueTypeUsageDTO: Hashable, Sendable, JSON.Coded {
        @Named("issueTypes")
        public var issueTypes: Atlassian.Jira.StatusProjectIssueTypeUsagePage?
        @Named("projectId")
        public var projectId: String?
        @Named("statusId")
        public var statusId: String?

        public init(issueTypes: Atlassian.Jira.StatusProjectIssueTypeUsagePage? = nil, projectId: String? = nil, statusId: String? = nil) {
            self.issueTypes = issueTypes
            self.projectId = projectId
            self.statusId = statusId
        }
    }
}
