import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityLevel: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("issueSecuritySchemeId")
        public var issueSecuritySchemeId: String?
        public var name: String?
        public var `self`: String?

        public init(description: String? = nil, id: String? = nil, isDefault: Bool? = nil, issueSecuritySchemeId: String? = nil, name: String? = nil, self _self: String? = nil) {
            self.description = description
            self.id = id
            self.isDefault = isDefault
            self.issueSecuritySchemeId = issueSecuritySchemeId
            self.name = name
            self.`self` = _self
        }
    }
}
