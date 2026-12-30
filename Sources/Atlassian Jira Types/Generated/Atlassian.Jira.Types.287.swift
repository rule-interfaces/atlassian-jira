public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowProjectIssueTypeUsagePage: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var values: [Atlassian.Jira.WorkflowProjectIssueTypeUsage]?

        public init(nextPageToken: String? = nil, values: [Atlassian.Jira.WorkflowProjectIssueTypeUsage]? = nil) {
            self.nextPageToken = nextPageToken
            self.values = values
        }
    }
}
