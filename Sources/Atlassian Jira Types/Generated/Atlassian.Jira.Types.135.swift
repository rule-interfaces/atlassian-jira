public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePrioritySchemeResponse: Hashable, Sendable, JSON.Coded {
        @Named("priorityScheme")
        public var priorityScheme: Atlassian.Jira.PrioritySchemeWithPaginatedPrioritiesAndProjects?
        public var task: Atlassian.Jira.TaskProgressOfJsonNode?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(priorityScheme: Atlassian.Jira.PrioritySchemeWithPaginatedPrioritiesAndProjects? = nil, task: Atlassian.Jira.TaskProgressOfJsonNode? = nil, additional: [String: JSON] = [:]) {
            self.priorityScheme = priorityScheme
            self.task = task
            self.additional = additional
        }
    }
}
