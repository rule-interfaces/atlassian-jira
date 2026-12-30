public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkPolicyOperationResponse: Hashable, Sendable, JSON.Coded {
        public var failed: [Atlassian.Jira.ProjectResult]?
        public var successful: [Atlassian.Jira.ProjectResult]?

        public init(failed: [Atlassian.Jira.ProjectResult]? = nil, successful: [Atlassian.Jira.ProjectResult]? = nil) {
            self.failed = failed
            self.successful = successful
        }
    }
}
