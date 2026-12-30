public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecuritySchemes: Hashable, Sendable, JSON.Coded {
        @Named("issueSecuritySchemes")
        public var issueSecuritySchemes: [Atlassian.Jira.SecurityScheme]?

        public init(issueSecuritySchemes: [Atlassian.Jira.SecurityScheme]? = nil) {
            self.issueSecuritySchemes = issueSecuritySchemes
        }
    }
}
