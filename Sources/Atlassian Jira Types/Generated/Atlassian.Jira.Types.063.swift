public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCreateMetadata: Hashable, Sendable, JSON.Coded {
        public var expand: String?
        public var projects: [Atlassian.Jira.ProjectIssueCreateMetadata]?

        public init(expand: String? = nil, projects: [Atlassian.Jira.ProjectIssueCreateMetadata]? = nil) {
            self.expand = expand
            self.projects = projects
        }
    }
}
