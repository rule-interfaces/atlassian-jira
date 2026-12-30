import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTemplatesProjectDetails: Hashable, Sendable, JSON.Coded {
        @Named("accessLevel")
        public var accessLevel: Atlassian.Jira.CustomTemplatesProjectDetails.AccessLevel?
        @Named("additionalProperties")
        public var additionalProperties: [String: String]?
        @Named("assigneeType")
        public var assigneeType: Atlassian.Jira.CustomTemplatesProjectDetails.AssigneeType?
        @Named("avatarId")
        public var avatarId: Int64?
        @Named("categoryId")
        public var categoryId: Int64?
        public var description: String?
        @Named("enableComponents")
        public var enableComponents: Bool?
        public var key: String?
        public var language: String?
        @Named("leadAccountId")
        public var leadAccountId: String?
        public var name: String?
        public var url: String?

        public init(
            accessLevel: Atlassian.Jira.CustomTemplatesProjectDetails.AccessLevel? = nil,
            additionalProperties: [String: String]? = nil,
            assigneeType: Atlassian.Jira.CustomTemplatesProjectDetails.AssigneeType? = nil,
            avatarId: Int64? = nil,
            categoryId: Int64? = nil,
            description: String? = nil,
            enableComponents: Bool? = nil,
            key: String? = nil,
            language: String? = nil,
            leadAccountId: String? = nil,
            name: String? = nil,
            url: String? = nil
        ) {
            self.accessLevel = accessLevel
            self.additionalProperties = additionalProperties
            self.assigneeType = assigneeType
            self.avatarId = avatarId
            self.categoryId = categoryId
            self.description = description
            self.enableComponents = enableComponents
            self.key = key
            self.language = language
            self.leadAccountId = leadAccountId
            self.name = name
            self.url = url
        }
    }
}

extension Atlassian.Jira.CustomTemplatesProjectDetails.AccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "limited": .limited
            case "private": .`private`
            case "free": .free
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .limited: "limited"
        case .`private`: "private"
        case .free: "free"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CustomTemplatesProjectDetails.AssigneeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_DEFAULT": .projectDefault
            case "COMPONENT_LEAD": .componentLead
            case "PROJECT_LEAD": .projectLead
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectDefault: "PROJECT_DEFAULT"
        case .componentLead: "COMPONENT_LEAD"
        case .projectLead: "PROJECT_LEAD"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CustomTemplatesProjectDetails {
    public enum AccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case limited
        case `private`
        case free
        case other(String)
    }
}

extension Atlassian.Jira.CustomTemplatesProjectDetails {
    public enum AssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case componentLead
        case projectLead
        case unassigned
        case other(String)
    }
}
