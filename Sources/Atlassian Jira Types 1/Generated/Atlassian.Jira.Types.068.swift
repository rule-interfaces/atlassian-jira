import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultLevelValue: Hashable, Sendable, JSON.Coded {
        @Named("defaultLevelId")
        public var defaultLevelId: String
        @Named("issueSecuritySchemeId")
        public var issueSecuritySchemeId: String
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(defaultLevelId: String, issueSecuritySchemeId: String, additional: [String: JSON] = [:]) {
            self.defaultLevelId = defaultLevelId
            self.issueSecuritySchemeId = issueSecuritySchemeId
            self.additional = additional
        }
    }
}
