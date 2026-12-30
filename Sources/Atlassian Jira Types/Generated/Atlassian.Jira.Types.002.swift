public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionSearchResponse: Hashable, Sendable, JSON.Coded {
        @Named("workItems")
        public var workItems: [Atlassian.Jira.AgentSessionSearchWorkItemResult]?

        public init(workItems: [Atlassian.Jira.AgentSessionSearchWorkItemResult]? = nil) {
            self.workItems = workItems
        }
    }
}
