import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeSchemePayload: Hashable, Sendable, JSON.Coded {
        @Named("defaultIssueTypeId")
        public var defaultIssueTypeId: String?
        public var description: String?
        @Named("issueTypeIds")
        public var issueTypeIds: [String]?
        public var name: String?
        public var pcri: String?

        public init(defaultIssueTypeId: String? = nil, description: String? = nil, issueTypeIds: [String]? = nil, name: String? = nil, pcri: String? = nil) {
            self.defaultIssueTypeId = defaultIssueTypeId
            self.description = description
            self.issueTypeIds = issueTypeIds
            self.name = name
            self.pcri = pcri
        }
    }
}
