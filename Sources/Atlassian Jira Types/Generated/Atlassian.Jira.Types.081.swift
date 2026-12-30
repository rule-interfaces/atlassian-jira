public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageOfWorklogs: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("startAt")
        public var startAt: Int32?
        public var total: Int32?
        public var worklogs: [Atlassian.Jira.Worklog]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(maxResults: Int32? = nil, startAt: Int32? = nil, total: Int32? = nil, worklogs: [Atlassian.Jira.Worklog]? = nil, additional: [String: JSON] = [:]) {
            self.maxResults = maxResults
            self.startAt = startAt
            self.total = total
            self.worklogs = worklogs
            self.additional = additional
        }
    }
}
