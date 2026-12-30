public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectDataPolicies: Hashable, Sendable, JSON.Coded {
        @Named("projectDataPolicies")
        public var projectDataPolicies: [Atlassian.Jira.ProjectWithDataPolicy]?

        public init(projectDataPolicies: [Atlassian.Jira.ProjectWithDataPolicy]? = nil) {
            self.projectDataPolicies = projectDataPolicies
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraExpressionsAnalysis: Hashable, Sendable, JSON.Coded {
        public var results: [Atlassian.Jira.JiraExpressionAnalysis]

        public init(results: [Atlassian.Jira.JiraExpressionAnalysis]) {
            self.results = results
        }
    }
}
