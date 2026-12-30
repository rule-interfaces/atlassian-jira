public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowValidationErrorList: Hashable, Sendable, JSON.Coded {
        public var errors: [Atlassian.Jira.WorkflowValidationError]?

        public init(errors: [Atlassian.Jira.WorkflowValidationError]? = nil) {
            self.errors = errors
        }
    }
}
