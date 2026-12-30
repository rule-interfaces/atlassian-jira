public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusWorkflowUsage: Hashable, Sendable, JSON.Coded {
        @Named("statusId")
        public var statusId: String?
        public var workflows: Atlassian.Jira.StatusWorkflowUsagePage?

        public init(statusId: String? = nil, workflows: Atlassian.Jira.StatusWorkflowUsagePage? = nil) {
            self.statusId = statusId
            self.workflows = workflows
        }
    }
}
