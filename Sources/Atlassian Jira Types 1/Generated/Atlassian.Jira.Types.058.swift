import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEntityPropertiesForMultiUpdate: Hashable, Sendable, JSON.Coded {
        @Named("issueID")
        public var issueId: Int64?
        public var properties: [String: JSON]?

        public init(issueId: Int64? = nil, properties: [String: JSON]? = nil) {
            self.issueId = issueId
            self.properties = properties
        }
    }
}
