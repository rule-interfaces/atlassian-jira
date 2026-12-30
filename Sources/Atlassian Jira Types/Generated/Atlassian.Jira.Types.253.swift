public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeSchemeProjects: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeScheme")
        public var issueTypeScheme: Atlassian.Jira.IssueTypeScheme
        @Named("projectIds")
        public var projectIds: [String]

        public init(issueTypeScheme: Atlassian.Jira.IssueTypeScheme, projectIds: [String]) {
            self.issueTypeScheme = issueTypeScheme
            self.projectIds = projectIds
        }
    }
}
