public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrioritySchemeId: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var task: Atlassian.Jira.TaskProgressOfJsonNode?

        public init(id: String? = nil, task: Atlassian.Jira.TaskProgressOfJsonNode? = nil) {
            self.id = id
            self.task = task
        }
    }
}
