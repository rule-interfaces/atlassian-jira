import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSecuritySchemeToProjectMapping: Hashable, Sendable, JSON.Coded {
        @Named("issueSecuritySchemeId")
        public var issueSecuritySchemeId: String?
        @Named("projectId")
        public var projectId: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(issueSecuritySchemeId: String? = nil, projectId: String? = nil, additional: [String: JSON] = [:]) {
            self.issueSecuritySchemeId = issueSecuritySchemeId
            self.projectId = projectId
            self.additional = additional
        }
    }
}
