import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectIssueTypeMapping: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String
        @Named("projectId")
        public var projectId: String

        public init(issueTypeId: String, projectId: String) {
            self.issueTypeId = issueTypeId
            self.projectId = projectId
        }
    }
}
