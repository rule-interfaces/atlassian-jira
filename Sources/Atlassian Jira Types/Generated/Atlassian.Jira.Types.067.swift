public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimpleListWrapperGroupName: Hashable, Sendable, JSON.Coded {
        public var callback: JSON?
        public var items: [Atlassian.Jira.GroupName]?
        @Named("max-results")
        public var maxResults: Int32?
        @Named("pagingCallback")
        public var pagingCallback: JSON?
        public var size: Int32?

        public init(callback: JSON? = nil, items: [Atlassian.Jira.GroupName]? = nil, maxResults: Int32? = nil, pagingCallback: JSON? = nil, size: Int32? = nil) {
            self.callback = callback
            self.items = items
            self.maxResults = maxResults
            self.pagingCallback = pagingCallback
            self.size = size
        }
    }
}
