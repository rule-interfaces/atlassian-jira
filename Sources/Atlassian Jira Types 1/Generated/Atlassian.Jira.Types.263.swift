import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectFeature: Hashable, Sendable, JSON.Coded {
        public var feature: String?
        @Named("imageUri")
        public var imageUri: String?
        @Named("localisedDescription")
        public var localisedDescription: String?
        @Named("localisedName")
        public var localisedName: String?
        public var prerequisites: [String]?
        @Named("projectId")
        public var projectId: Int64?
        public var state: Atlassian.Jira.ProjectFeature.State?
        @Named("toggleLocked")
        public var toggleLocked: Bool?

        public init(
            feature: String? = nil,
            imageUri: String? = nil,
            localisedDescription: String? = nil,
            localisedName: String? = nil,
            prerequisites: [String]? = nil,
            projectId: Int64? = nil,
            state: Atlassian.Jira.ProjectFeature.State? = nil,
            toggleLocked: Bool? = nil
        ) {
            self.feature = feature
            self.imageUri = imageUri
            self.localisedDescription = localisedDescription
            self.localisedName = localisedName
            self.prerequisites = prerequisites
            self.projectId = projectId
            self.state = state
            self.toggleLocked = toggleLocked
        }
    }
}

extension Atlassian.Jira.ProjectFeature.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            case "COMING_SOON": .comingSoon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .comingSoon: "COMING_SOON"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ProjectFeature {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case comingSoon
        case other(String)
    }
}
