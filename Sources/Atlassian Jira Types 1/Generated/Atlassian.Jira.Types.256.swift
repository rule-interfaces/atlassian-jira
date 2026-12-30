import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpandPrioritySchemePage: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("startAt")
        public var startAt: Int64?
        public var total: Int64?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(maxResults: Int32? = nil, startAt: Int64? = nil, total: Int64? = nil, additional: [String: JSON] = [:]) {
            self.maxResults = maxResults
            self.startAt = startAt
            self.total = total
            self.additional = additional
        }
    }
}
