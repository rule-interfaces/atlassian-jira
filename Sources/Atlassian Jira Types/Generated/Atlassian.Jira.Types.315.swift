public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityLevelPayload: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("isDefault")
        public var isDefault: Bool?
        public var name: String?
        public var pcri: String?
        @Named("securityLevelMembers")
        public var securityLevelMembers: [Atlassian.Jira.SecurityLevelMemberPayload]?

        public init(description: String? = nil, isDefault: Bool? = nil, name: String? = nil, pcri: String? = nil, securityLevelMembers: [Atlassian.Jira.SecurityLevelMemberPayload]? = nil) {
            self.description = description
            self.isDefault = isDefault
            self.name = name
            self.pcri = pcri
            self.securityLevelMembers = securityLevelMembers
        }
    }
}
