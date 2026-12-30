public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterSubscriptionsList: Hashable, Sendable, JSON.Coded {
        @Named("end-index")
        public var endIndex: Int32?
        public var items: [Atlassian.Jira.FilterSubscription]?
        @Named("max-results")
        public var maxResults: Int32?
        public var size: Int32?
        @Named("start-index")
        public var startIndex: Int32?

        public init(endIndex: Int32? = nil, items: [Atlassian.Jira.FilterSubscription]? = nil, maxResults: Int32? = nil, size: Int32? = nil, startIndex: Int32? = nil) {
            self.endIndex = endIndex
            self.items = items
            self.maxResults = maxResults
            self.size = size
            self.startIndex = startIndex
        }
    }
}
