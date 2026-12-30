public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityScheme: Hashable, Sendable, JSON.Coded {
        @Named("defaultSecurityLevelId")
        public var defaultSecurityLevelId: Int64?
        public var description: String?
        public var id: Int64?
        public var levels: [Atlassian.Jira.SecurityLevel]?
        public var name: String?
        public var `self`: String?

        public init(defaultSecurityLevelId: Int64? = nil, description: String? = nil, id: Int64? = nil, levels: [Atlassian.Jira.SecurityLevel]? = nil, name: String? = nil, self _self: String? = nil) {
            self.defaultSecurityLevelId = defaultSecurityLevelId
            self.description = description
            self.id = id
            self.levels = levels
            self.name = name
            self.`self` = _self
        }
    }
}
