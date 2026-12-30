public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeScreenSchemesProjects: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeScreenScheme")
        public var issueTypeScreenScheme: Atlassian.Jira.IssueTypeScreenScheme
        @Named("projectIds")
        public var projectIds: [String]

        public init(issueTypeScreenScheme: Atlassian.Jira.IssueTypeScreenScheme, projectIds: [String]) {
            self.issueTypeScreenScheme = issueTypeScreenScheme
            self.projectIds = projectIds
        }
    }
}
