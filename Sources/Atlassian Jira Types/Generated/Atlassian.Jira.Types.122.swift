public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanCursorPage: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var last: Bool?
        @Named("nextPageCursor")
        public var nextPageCursor: String?
        public var size: Int32?
        public var total: Int64?
        public var values: [Atlassian.Jira.GetPlanResponseForPage]?

        public init(cursor: String? = nil, last: Bool? = nil, nextPageCursor: String? = nil, size: Int32? = nil, total: Int64? = nil, values: [Atlassian.Jira.GetPlanResponseForPage]? = nil) {
            self.cursor = cursor
            self.last = last
            self.nextPageCursor = nextPageCursor
            self.size = size
            self.total = total
            self.values = values
        }
    }
}
