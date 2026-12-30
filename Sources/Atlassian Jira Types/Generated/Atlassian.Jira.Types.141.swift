public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeWithStatus: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var `self`: String
        public var statuses: [Atlassian.Jira.StatusDetails]
        public var subtask: Bool

        public init(id: String, name: String, self _self: String, statuses: [Atlassian.Jira.StatusDetails], subtask: Bool) {
            self.id = id
            self.name = name
            self.`self` = _self
            self.statuses = statuses
            self.subtask = subtask
        }
    }
}
