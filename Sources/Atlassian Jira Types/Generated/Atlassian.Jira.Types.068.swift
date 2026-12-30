public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageOfChangelogs: Hashable, Sendable, JSON.Coded {
        public var histories: [Atlassian.Jira.Changelog]?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("startAt")
        public var startAt: Int32?
        public var total: Int32?

        public init(histories: [Atlassian.Jira.Changelog]? = nil, maxResults: Int32? = nil, startAt: Int32? = nil, total: Int32? = nil) {
            self.histories = histories
            self.maxResults = maxResults
            self.startAt = startAt
            self.total = total
        }
    }
}
