public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRole: Hashable, Sendable, JSON.Coded {
        public var actors: [Atlassian.Jira.RoleActor]?
        public var admin: Bool?
        @Named("currentUserRole")
        public var currentUserRole: Bool?
        public var `default`: Bool?
        public var description: String?
        public var id: Int64?
        public var name: String?
        @Named("roleConfigurable")
        public var roleConfigurable: Bool?
        public var scope: Atlassian.Jira.Scope?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("translatedName")
        public var translatedName: String?

        public init(
            actors: [Atlassian.Jira.RoleActor]? = nil,
            admin: Bool? = nil,
            currentUserRole: Bool? = nil,
            default: Bool? = nil,
            description: String? = nil,
            id: Int64? = nil,
            name: String? = nil,
            roleConfigurable: Bool? = nil,
            scope: Atlassian.Jira.Scope? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            translatedName: String? = nil
        ) {
            self.actors = actors
            self.admin = admin
            self.currentUserRole = currentUserRole
            self.`default` = `default`
            self.description = description
            self.id = id
            self.name = name
            self.roleConfigurable = roleConfigurable
            self.scope = scope
            self.`self` = _self
            self.translatedName = translatedName
        }
    }
}
