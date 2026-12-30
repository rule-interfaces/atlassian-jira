public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Priority: Hashable, Sendable, JSON.Coded {
        @Named("avatarId")
        public var avatarId: Int64?
        public var description: String?
        @Named("iconUrl")
        public var iconUrl: String?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        public var name: String?
        public var schemes: Atlassian.Jira.ExpandPrioritySchemePage?
        public var `self`: String?
        @Named("statusColor")
        public var statusColor: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            avatarId: Int64? = nil,
            description: String? = nil,
            iconUrl: String? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            name: String? = nil,
            schemes: Atlassian.Jira.ExpandPrioritySchemePage? = nil,
            self _self: String? = nil,
            statusColor: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.avatarId = avatarId
            self.description = description
            self.iconUrl = iconUrl
            self.id = id
            self.isDefault = isDefault
            self.name = name
            self.schemes = schemes
            self.`self` = _self
            self.statusColor = statusColor
            self.additional = additional
        }
    }
}
