import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeSchemeID: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeSchemeId")
        public var issueTypeSchemeId: String

        public init(issueTypeSchemeId: String) {
            self.issueTypeSchemeId = issueTypeSchemeId
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeScreenSchemeMapping: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String
        @Named("screenSchemeId")
        public var screenSchemeId: String

        public init(issueTypeId: String, screenSchemeId: String) {
            self.issueTypeId = issueTypeId
            self.screenSchemeId = screenSchemeId
        }
    }
}
