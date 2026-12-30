public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeIssueCreateMetadata: Hashable, Sendable, JSON.Coded {
        @Named("avatarId")
        public var avatarId: Int64?
        public var description: String?
        @Named("entityId")
        public var entityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var expand: String?
        public var fields: [String: Atlassian.Jira.FieldMetadata]?
        @Named("hierarchyLevel")
        public var hierarchyLevel: Int32?
        @Named("iconUrl")
        public var iconUrl: String?
        public var id: String?
        public var name: String?
        public var scope: Atlassian.Jira.Scope?
        public var `self`: String?
        public var subtask: Bool?

        public init(
            avatarId: Int64? = nil,
            description: String? = nil,
            entityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            expand: String? = nil,
            fields: [String: Atlassian.Jira.FieldMetadata]? = nil,
            hierarchyLevel: Int32? = nil,
            iconUrl: String? = nil,
            id: String? = nil,
            name: String? = nil,
            scope: Atlassian.Jira.Scope? = nil,
            self _self: String? = nil,
            subtask: Bool? = nil
        ) {
            self.avatarId = avatarId
            self.description = description
            self.entityId = entityId
            self.expand = expand
            self.fields = fields
            self.hierarchyLevel = hierarchyLevel
            self.iconUrl = iconUrl
            self.id = id
            self.name = name
            self.scope = scope
            self.`self` = _self
            self.subtask = subtask
        }
    }
}
