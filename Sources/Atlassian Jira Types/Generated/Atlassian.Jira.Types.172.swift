public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowHistoryListResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Atlassian.Jira.WorkflowHistoryItem]?

        public init(entries: [Atlassian.Jira.WorkflowHistoryItem]? = nil) {
            self.entries = entries
        }
    }
}
