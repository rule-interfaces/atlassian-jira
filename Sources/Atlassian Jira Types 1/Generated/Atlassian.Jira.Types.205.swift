import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeToContextMapping: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        @Named("isAnyIssueType")
        public var isAnyIssueType: Bool?
        @Named("issueTypeId")
        public var issueTypeId: String?

        public init(contextId: String, isAnyIssueType: Bool? = nil, issueTypeId: String? = nil) {
            self.contextId = contextId
            self.isAnyIssueType = isAnyIssueType
            self.issueTypeId = issueTypeId
        }
    }
}
