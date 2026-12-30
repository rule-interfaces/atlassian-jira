import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredMappingByIssueType: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String?
        @Named("statusIds")
        public var statusIds: [String]?

        public init(issueTypeId: String? = nil, statusIds: [String]? = nil) {
            self.issueTypeId = issueTypeId
            self.statusIds = statusIds
        }
    }
}
