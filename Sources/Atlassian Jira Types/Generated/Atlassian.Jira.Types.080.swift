public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Watchers: Hashable, Sendable, JSON.Coded {
        @Named("isWatching")
        public var isWatching: Bool?
        public var `self`: String?
        @Named("watchCount")
        public var watchCount: Int32?
        public var watchers: [Atlassian.Jira.UserDetails]?

        public init(isWatching: Bool? = nil, self _self: String? = nil, watchCount: Int32? = nil, watchers: [Atlassian.Jira.UserDetails]? = nil) {
            self.isWatching = isWatching
            self.`self` = _self
            self.watchCount = watchCount
            self.watchers = watchers
        }
    }
}
