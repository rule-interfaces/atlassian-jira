public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecuritySchemePayload: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var pcri: String?
        @Named("securityLevels")
        public var securityLevels: [Atlassian.Jira.SecurityLevelPayload]?

        public init(description: String? = nil, name: String? = nil, pcri: String? = nil, securityLevels: [Atlassian.Jira.SecurityLevelPayload]? = nil) {
            self.description = description
            self.name = name
            self.pcri = pcri
            self.securityLevels = securityLevels
        }
    }
}
