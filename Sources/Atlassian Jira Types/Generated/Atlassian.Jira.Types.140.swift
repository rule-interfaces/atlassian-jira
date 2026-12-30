public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRoleDetails: Hashable, Sendable, JSON.Coded {
        public var admin: Bool?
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
        public var type: Atlassian.Jira.ProjectRoleDetails.TypeValue?

        public init(
            admin: Bool? = nil,
            default: Bool? = nil,
            description: String? = nil,
            id: Int64? = nil,
            name: String? = nil,
            roleConfigurable: Bool? = nil,
            scope: Atlassian.Jira.Scope? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            translatedName: String? = nil,
            type: Atlassian.Jira.ProjectRoleDetails.TypeValue? = nil
        ) {
            self.admin = admin
            self.`default` = `default`
            self.description = description
            self.id = id
            self.name = name
            self.roleConfigurable = roleConfigurable
            self.scope = scope
            self.`self` = _self
            self.translatedName = translatedName
            self.type = type
        }
    }
}

extension Atlassian.Jira.ProjectRoleDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "GUEST_ROLE": .guestRole
            case "AI_AGENT_ROLE": .aiAgentRole
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .guestRole: "GUEST_ROLE"
        case .aiAgentRole: "AI_AGENT_ROLE"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ProjectRoleDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case guestRole
        case aiAgentRole
        case other(String)
    }
}
