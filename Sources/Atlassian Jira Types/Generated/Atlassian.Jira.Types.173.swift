public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowHistoryReadResponse: Hashable, Sendable, JSON.Coded {
        public var statuses: [Atlassian.Jira.WorkflowDocumentStatus]?
        public var workflows: [Atlassian.Jira.WorkflowDocument]?

        public init(statuses: [Atlassian.Jira.WorkflowDocumentStatus]? = nil, workflows: [Atlassian.Jira.WorkflowDocument]? = nil) {
            self.statuses = statuses
            self.workflows = workflows
        }
    }
}
