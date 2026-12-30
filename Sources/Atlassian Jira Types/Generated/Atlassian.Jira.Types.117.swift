public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionGrant: Hashable, Sendable, JSON.Coded {
        public var holder: Atlassian.Jira.PermissionHolder?
        public var id: Int64?
        public var permission: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            holder: Atlassian.Jira.PermissionHolder? = nil,
            id: Int64? = nil,
            permission: String? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.holder = holder
            self.id = id
            self.permission = permission
            self.`self` = _self
            self.additional = additional
        }
    }
}
