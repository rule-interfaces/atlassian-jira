public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageOfCreateMetaIssueTypeWithField: Hashable, Sendable, JSON.Coded {
        public var fields: [Atlassian.Jira.FieldCreateMetadata]?
        @Named("maxResults")
        public var maxResults: Int32?
        public var results: [Atlassian.Jira.FieldCreateMetadata]?
        @Named("startAt")
        public var startAt: Int64?
        public var total: Int64?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            fields: [Atlassian.Jira.FieldCreateMetadata]? = nil,
            maxResults: Int32? = nil,
            results: [Atlassian.Jira.FieldCreateMetadata]? = nil,
            startAt: Int64? = nil,
            total: Int64? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.fields = fields
            self.maxResults = maxResults
            self.results = results
            self.startAt = startAt
            self.total = total
            self.additional = additional
        }
    }
}
