public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoardsPayload: Hashable, Sendable, JSON.Coded {
        public var boards: [Atlassian.Jira.BoardPayload]?

        public init(boards: [Atlassian.Jira.BoardPayload]? = nil) {
            self.boards = boards
        }
    }
}
