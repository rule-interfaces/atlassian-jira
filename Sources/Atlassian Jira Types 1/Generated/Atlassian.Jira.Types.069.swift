import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecuritySchemeLevelMember: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var parameter: String?

        public init(type: String, parameter: String? = nil) {
            self.type = type
            self.parameter = parameter
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OldToNewSecurityLevelMappings: Hashable, Sendable, JSON.Coded {
        @Named("newLevelId")
        public var newLevelId: String
        @Named("oldLevelId")
        public var oldLevelId: String

        public init(newLevelId: String, oldLevelId: String) {
            self.newLevelId = newLevelId
            self.oldLevelId = oldLevelId
        }
    }
}
