import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake)
    public struct ContextForProjectAndIssueType: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String
        @Named("projectId")
        public var projectId: String
        @Named("contextId")
        public var contextId: String?

        public init(issueTypeId: String, projectId: String, contextId: String? = nil) {
            self.issueTypeId = issueTypeId
            self.projectId = projectId
            self.contextId = contextId
        }
    }
}
