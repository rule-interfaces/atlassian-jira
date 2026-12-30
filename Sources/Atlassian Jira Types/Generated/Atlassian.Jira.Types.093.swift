public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecuritySchemeLevel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @Named("isDefault")
        public var isDefault: Bool?
        public var members: [Atlassian.Jira.SecuritySchemeLevelMember]?

        public init(name: String, description: String? = nil, isDefault: Bool? = nil, members: [Atlassian.Jira.SecuritySchemeLevelMember]? = nil) {
            self.name = name
            self.description = description
            self.isDefault = isDefault
            self.members = members
        }
    }
}
