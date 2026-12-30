import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectPayload: Hashable, Sendable, JSON.Coded {
        @Named("fieldLayoutSchemeId")
        public var fieldLayoutSchemeId: String?
        @Named("issueSecuritySchemeId")
        public var issueSecuritySchemeId: String?
        @Named("issueTypeSchemeId")
        public var issueTypeSchemeId: String?
        @Named("issueTypeScreenSchemeId")
        public var issueTypeScreenSchemeId: String?
        @Named("notificationSchemeId")
        public var notificationSchemeId: String?
        public var pcri: String?
        @Named("permissionSchemeId")
        public var permissionSchemeId: String?
        @Named("projectTypeKey")
        public var projectTypeKey: Atlassian.Jira.ProjectPayload.ProjectTypeKey?
        @Named("workflowSchemeId")
        public var workflowSchemeId: String?

        public init(
            fieldLayoutSchemeId: String? = nil,
            issueSecuritySchemeId: String? = nil,
            issueTypeSchemeId: String? = nil,
            issueTypeScreenSchemeId: String? = nil,
            notificationSchemeId: String? = nil,
            pcri: String? = nil,
            permissionSchemeId: String? = nil,
            projectTypeKey: Atlassian.Jira.ProjectPayload.ProjectTypeKey? = nil,
            workflowSchemeId: String? = nil
        ) {
            self.fieldLayoutSchemeId = fieldLayoutSchemeId
            self.issueSecuritySchemeId = issueSecuritySchemeId
            self.issueTypeSchemeId = issueTypeSchemeId
            self.issueTypeScreenSchemeId = issueTypeScreenSchemeId
            self.notificationSchemeId = notificationSchemeId
            self.pcri = pcri
            self.permissionSchemeId = permissionSchemeId
            self.projectTypeKey = projectTypeKey
            self.workflowSchemeId = workflowSchemeId
        }
    }
}

extension Atlassian.Jira.ProjectPayload.ProjectTypeKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "software": .software
            case "business": .business
            case "service_desk": .serviceDesk
            case "product_discovery": .productDiscovery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .software: "software"
        case .business: "business"
        case .serviceDesk: "service_desk"
        case .productDiscovery: "product_discovery"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ProjectPayload {
    public enum ProjectTypeKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case software
        case business
        case serviceDesk
        case productDiscovery
        case other(String)
    }
}
