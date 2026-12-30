public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageOfDashboards: Hashable, Sendable, JSON.Coded {
        public var dashboards: [Atlassian.Jira.Dashboard]?
        @Named("maxResults")
        public var maxResults: Int32?
        public var next: String?
        public var prev: String?
        @Named("startAt")
        public var startAt: Int32?
        public var total: Int32?

        public init(dashboards: [Atlassian.Jira.Dashboard]? = nil, maxResults: Int32? = nil, next: String? = nil, prev: String? = nil, startAt: Int32? = nil, total: Int32? = nil) {
            self.dashboards = dashboards
            self.maxResults = maxResults
            self.next = next
            self.prev = prev
            self.startAt = startAt
            self.total = total
        }
    }
}
