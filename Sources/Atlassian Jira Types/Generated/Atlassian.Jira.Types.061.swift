public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageOfCreateMetaIssueTypes: Hashable, Sendable, JSON.Coded {
        @Named("createMetaIssueType")
        public var createMetaIssueType: [Atlassian.Jira.IssueTypeIssueCreateMetadata]?
        @Named("issueTypes")
        public var issueTypes: [Atlassian.Jira.IssueTypeIssueCreateMetadata]?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("startAt")
        public var startAt: Int64?
        public var total: Int64?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            createMetaIssueType: [Atlassian.Jira.IssueTypeIssueCreateMetadata]? = nil,
            issueTypes: [Atlassian.Jira.IssueTypeIssueCreateMetadata]? = nil,
            maxResults: Int32? = nil,
            startAt: Int64? = nil,
            total: Int64? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.createMetaIssueType = createMetaIssueType
            self.issueTypes = issueTypes
            self.maxResults = maxResults
            self.startAt = startAt
            self.total = total
            self.additional = additional
        }
    }
}
