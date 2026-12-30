public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageOfStatuses: Hashable, Sendable, JSON.Coded {
        @Named("isLast")
        public var isLast: Bool?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextPage")
        public var nextPage: String?
        public var `self`: String?
        @Named("startAt")
        public var startAt: Int64?
        public var total: Int64?
        public var values: [Atlassian.Jira.JiraStatus]?

        public init(
            isLast: Bool? = nil,
            maxResults: Int32? = nil,
            nextPage: String? = nil,
            self _self: String? = nil,
            startAt: Int64? = nil,
            total: Int64? = nil,
            values: [Atlassian.Jira.JiraStatus]? = nil
        ) {
            self.isLast = isLast
            self.maxResults = maxResults
            self.nextPage = nextPage
            self.`self` = _self
            self.startAt = startAt
            self.total = total
            self.values = values
        }
    }
}
