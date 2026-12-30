public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectDetails: Hashable, Sendable, JSON.Coded {
        @Named("avatarUrls")
        public var avatarUrls: Atlassian.Jira.AvatarUrls?
        public var id: String?
        public var key: String?
        public var name: String?
        @Named("projectCategory")
        public var projectCategory: Atlassian.Jira.UpdatedProjectCategory?
        @Named("projectTypeKey")
        public var projectTypeKey: Atlassian.Jira.ProjectDetails.ProjectTypeKey?
        public var `self`: String?
        public var simplified: Bool?

        public init(
            avatarUrls: Atlassian.Jira.AvatarUrls? = nil,
            id: String? = nil,
            key: String? = nil,
            name: String? = nil,
            projectCategory: Atlassian.Jira.UpdatedProjectCategory? = nil,
            projectTypeKey: Atlassian.Jira.ProjectDetails.ProjectTypeKey? = nil,
            self _self: String? = nil,
            simplified: Bool? = nil
        ) {
            self.avatarUrls = avatarUrls
            self.id = id
            self.key = key
            self.name = name
            self.projectCategory = projectCategory
            self.projectTypeKey = projectTypeKey
            self.`self` = _self
            self.simplified = simplified
        }
    }
}

extension Atlassian.Jira.ProjectDetails.ProjectTypeKey {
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

extension Atlassian.Jira.ProjectDetails {
    public enum ProjectTypeKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case software
        case serviceDesk
        case business
        case productDiscovery
        case other(String)
    }
}
