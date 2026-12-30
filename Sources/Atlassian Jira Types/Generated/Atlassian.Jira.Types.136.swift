public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var archived: Bool?
        @Named("archivedBy")
        public var archivedBy: Atlassian.Jira.User?
        @Named("archivedDate")
        public var archivedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("assigneeType")
        public var assigneeType: Atlassian.Jira.Project.AssigneeType?
        @Named("avatarUrls")
        public var avatarUrls: Atlassian.Jira.AvatarUrls?
        public var components: [Atlassian.Jira.ProjectComponent]?
        public var deleted: Bool?
        @Named("deletedBy")
        public var deletedBy: Atlassian.Jira.User?
        @Named("deletedDate")
        public var deletedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var email: String?
        public var expand: String?
        public var favourite: Bool?
        public var id: String?
        public var insight: Atlassian.Jira.ProjectInsight?
        @Named("isPrivate")
        public var isPrivate: Bool?
        @Named("issueTypeHierarchy")
        public var issueTypeHierarchy: Atlassian.Jira.Hierarchy?
        @Named("issueTypes")
        public var issueTypes: [Atlassian.Jira.IssueTypeDetails]?
        public var key: String?
        @Named("landingPageInfo")
        public var landingPageInfo: Atlassian.Jira.ProjectLandingPageInfo?
        public var lead: Atlassian.Jira.User?
        public var name: String?
        public var permissions: Atlassian.Jira.ProjectPermissions?
        @Named("projectCategory")
        public var projectCategory: Atlassian.Jira.ProjectCategory?
        @Named("projectTypeKey")
        public var projectTypeKey: Atlassian.Jira.Project.ProjectTypeKey?
        public var properties: [String: JSON]?
        @Named("retentionTillDate")
        public var retentionTillDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var roles: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var simplified: Bool?
        public var style: Atlassian.Jira.Project.Style?
        public var url: String?
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var versions: [Atlassian.Jira.Version]?

        @inline(never)
        public init(
            archived: Bool? = nil,
            archivedBy: Atlassian.Jira.User? = nil,
            archivedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assigneeType: Atlassian.Jira.Project.AssigneeType? = nil,
            avatarUrls: Atlassian.Jira.AvatarUrls? = nil,
            components: [Atlassian.Jira.ProjectComponent]? = nil,
            deleted: Bool? = nil,
            deletedBy: Atlassian.Jira.User? = nil,
            deletedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            email: String? = nil,
            expand: String? = nil,
            favourite: Bool? = nil,
            id: String? = nil,
            insight: Atlassian.Jira.ProjectInsight? = nil,
            isPrivate: Bool? = nil,
            issueTypeHierarchy: Atlassian.Jira.Hierarchy? = nil,
            issueTypes: [Atlassian.Jira.IssueTypeDetails]? = nil,
            key: String? = nil,
            landingPageInfo: Atlassian.Jira.ProjectLandingPageInfo? = nil,
            lead: Atlassian.Jira.User? = nil,
            name: String? = nil,
            permissions: Atlassian.Jira.ProjectPermissions? = nil,
            projectCategory: Atlassian.Jira.ProjectCategory? = nil,
            projectTypeKey: Atlassian.Jira.Project.ProjectTypeKey? = nil,
            properties: [String: JSON]? = nil,
            retentionTillDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            roles: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            simplified: Bool? = nil,
            style: Atlassian.Jira.Project.Style? = nil,
            url: String? = nil,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            versions: [Atlassian.Jira.Version]? = nil
        ) {
            self.archived = archived
            self.archivedBy = archivedBy
            self.archivedDate = archivedDate
            self.assigneeType = assigneeType
            self.avatarUrls = avatarUrls
            self.components = components
            self.deleted = deleted
            self.deletedBy = deletedBy
            self.deletedDate = deletedDate
            self.description = description
            self.email = email
            self.expand = expand
            self.favourite = favourite
            self.id = id
            self.insight = insight
            self.isPrivate = isPrivate
            self.issueTypeHierarchy = issueTypeHierarchy
            self.issueTypes = issueTypes
            self.key = key
            self.landingPageInfo = landingPageInfo
            self.lead = lead
            self.name = name
            self.permissions = permissions
            self.projectCategory = projectCategory
            self.projectTypeKey = projectTypeKey
            self.properties = properties
            self.retentionTillDate = retentionTillDate
            self.roles = roles
            self.`self` = _self
            self.simplified = simplified
            self.style = style
            self.url = url
            self.uuid = uuid
            self.versions = versions
        }
    }
}

extension Atlassian.Jira.Project.AssigneeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_LEAD": .projectLead
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectLead: "PROJECT_LEAD"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.Project.ProjectTypeKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "software": .software
            case "service_desk": .serviceDesk
            case "business": .business
            case "product_discovery": .productDiscovery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .software: "software"
        case .serviceDesk: "service_desk"
        case .business: "business"
        case .productDiscovery: "product_discovery"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.Project.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classic": .classic
            case "next-gen": .nextGen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classic: "classic"
        case .nextGen: "next-gen"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.Project {
    public enum AssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectLead
        case unassigned
        case other(String)
    }
}

extension Atlassian.Jira.Project {
    public enum ProjectTypeKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case software
        case serviceDesk
        case business
        case productDiscovery
        case other(String)
    }
}

extension Atlassian.Jira.Project {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classic
        case nextGen
        case other(String)
    }
}
