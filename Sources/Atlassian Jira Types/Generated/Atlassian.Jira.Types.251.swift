public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityLevelMember: Hashable, Sendable, JSON.Coded {
        public var holder: Atlassian.Jira.PermissionHolder
        public var id: String
        @Named("issueSecurityLevelId")
        public var issueSecurityLevelId: String
        @Named("issueSecuritySchemeId")
        public var issueSecuritySchemeId: String
        public var managed: Bool?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(holder: Atlassian.Jira.PermissionHolder, id: String, issueSecurityLevelId: String, issueSecuritySchemeId: String, managed: Bool? = nil, additional: [String: JSON] = [:]) {
            self.holder = holder
            self.id = id
            self.issueSecurityLevelId = issueSecurityLevelId
            self.issueSecuritySchemeId = issueSecuritySchemeId
            self.managed = managed
            self.additional = additional
        }
    }
}
