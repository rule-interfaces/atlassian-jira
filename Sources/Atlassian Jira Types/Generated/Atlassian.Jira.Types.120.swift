public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionScheme: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var expand: String?
        public var id: Int64?
        public var permissions: [Atlassian.Jira.PermissionGrant]?
        public var scope: Atlassian.Jira.Scope?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            name: String,
            description: String? = nil,
            expand: String? = nil,
            id: Int64? = nil,
            permissions: [Atlassian.Jira.PermissionGrant]? = nil,
            scope: Atlassian.Jira.Scope? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.name = name
            self.description = description
            self.expand = expand
            self.id = id
            self.permissions = permissions
            self.scope = scope
            self.`self` = _self
            self.additional = additional
        }
    }
}
