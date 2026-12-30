import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeSchemeMapping: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String
        @Named("issueTypeSchemeId")
        public var issueTypeSchemeId: String

        public init(issueTypeId: String, issueTypeSchemeId: String) {
            self.issueTypeId = issueTypeId
            self.issueTypeSchemeId = issueTypeSchemeId
        }
    }
}
