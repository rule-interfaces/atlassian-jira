import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectIssueTypeQueryContext: Hashable, Sendable, JSON.Coded {
        @Named("issueTypes")
        public var issueTypes: [String]?
        public var project: String?

        public init(issueTypes: [String]? = nil, project: String? = nil) {
            self.issueTypes = issueTypes
            self.project = project
        }
    }
}
