public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageOfComments: Hashable, Sendable, JSON.Coded {
        public var comments: [Atlassian.Jira.Comment]?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("startAt")
        public var startAt: Int64?
        public var total: Int64?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(comments: [Atlassian.Jira.Comment]? = nil, maxResults: Int32? = nil, startAt: Int64? = nil, total: Int64? = nil, additional: [String: JSON] = [:]) {
            self.comments = comments
            self.maxResults = maxResults
            self.startAt = startAt
            self.total = total
            self.additional = additional
        }
    }
}
