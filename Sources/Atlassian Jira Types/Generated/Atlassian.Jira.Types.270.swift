public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeProjectCreatePayload: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeHierarchy")
        public var issueTypeHierarchy: [Atlassian.Jira.IssueTypeHierarchyPayload?]?
        @Named("issueTypeScheme")
        public var issueTypeScheme: Atlassian.Jira.IssueTypeSchemePayload?
        @Named("issueTypes")
        public var issueTypes: [Atlassian.Jira.IssueTypePayload?]?

        public init(
            issueTypeHierarchy: [Atlassian.Jira.IssueTypeHierarchyPayload?]? = nil,
            issueTypeScheme: Atlassian.Jira.IssueTypeSchemePayload? = nil,
            issueTypes: [Atlassian.Jira.IssueTypePayload?]? = nil
        ) {
            self.issueTypeHierarchy = issueTypeHierarchy
            self.issueTypeScheme = issueTypeScheme
            self.issueTypes = issueTypes
        }
    }
}
