import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeScreenSchemeItem: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String
        @Named("issueTypeScreenSchemeId")
        public var issueTypeScreenSchemeId: String
        @Named("screenSchemeId")
        public var screenSchemeId: String

        public init(issueTypeId: String, issueTypeScreenSchemeId: String, screenSchemeId: String) {
            self.issueTypeId = issueTypeId
            self.issueTypeScreenSchemeId = issueTypeScreenSchemeId
            self.screenSchemeId = screenSchemeId
        }
    }
}
