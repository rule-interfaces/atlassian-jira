public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Atlassian.Jira.PolicyApplicationViolation]?
        public var message: String?
        @Named("projectId")
        public var projectId: Int64?

        public init(errors: [Atlassian.Jira.PolicyApplicationViolation]? = nil, message: String? = nil, projectId: Int64? = nil) {
            self.errors = errors
            self.message = message
            self.projectId = projectId
        }
    }
}
