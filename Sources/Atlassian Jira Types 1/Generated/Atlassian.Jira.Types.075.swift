import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertedJQLQueries: Hashable, Sendable, JSON.Coded {
        @Named("queriesWithUnknownUsers")
        public var queriesWithUnknownUsers: [Atlassian.Jira.JQLQueryWithUnknownUsers]?
        @Named("queryStrings")
        public var queryStrings: [String]?

        public init(queriesWithUnknownUsers: [Atlassian.Jira.JQLQueryWithUnknownUsers]? = nil, queryStrings: [String]? = nil) {
            self.queriesWithUnknownUsers = queriesWithUnknownUsers
            self.queryStrings = queryStrings
        }
    }
}
