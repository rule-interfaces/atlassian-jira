public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dashboard: Hashable, Sendable, JSON.Coded {
        @Named("automaticRefreshMs")
        public var automaticRefreshMs: Int32?
        public var description: String?
        @Named("editPermissions")
        public var editPermissions: [Atlassian.Jira.SharePermission]?
        public var id: String?
        @Named("isFavourite")
        public var isFavourite: Bool?
        @Named("isWritable")
        public var isWritable: Bool?
        public var name: String?
        public var owner: Atlassian.Jira.UserBean?
        public var popularity: Int64?
        public var rank: Int32?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("sharePermissions")
        public var sharePermissions: [Atlassian.Jira.SharePermission]?
        @Named("systemDashboard")
        public var systemDashboard: Bool?
        public var view: String?

        public init(
            automaticRefreshMs: Int32? = nil,
            description: String? = nil,
            editPermissions: [Atlassian.Jira.SharePermission]? = nil,
            id: String? = nil,
            isFavourite: Bool? = nil,
            isWritable: Bool? = nil,
            name: String? = nil,
            owner: Atlassian.Jira.UserBean? = nil,
            popularity: Int64? = nil,
            rank: Int32? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sharePermissions: [Atlassian.Jira.SharePermission]? = nil,
            systemDashboard: Bool? = nil,
            view: String? = nil
        ) {
            self.automaticRefreshMs = automaticRefreshMs
            self.description = description
            self.editPermissions = editPermissions
            self.id = id
            self.isFavourite = isFavourite
            self.isWritable = isWritable
            self.name = name
            self.owner = owner
            self.popularity = popularity
            self.rank = rank
            self.`self` = _self
            self.sharePermissions = sharePermissions
            self.systemDashboard = systemDashboard
            self.view = view
        }
    }
}
