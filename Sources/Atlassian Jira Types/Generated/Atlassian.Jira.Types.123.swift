public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPlanResponse: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var scheduling: Atlassian.Jira.GetSchedulingResponse
        public var status: Atlassian.Jira.GetPlanResponse.Status
        @Named("crossProjectReleases")
        public var crossProjectReleases: [Atlassian.Jira.GetCrossProjectReleaseResponse]?
        @Named("customFields")
        public var customFields: [Atlassian.Jira.GetCustomFieldResponse]?
        @Named("exclusionRules")
        public var exclusionRules: Atlassian.Jira.GetExclusionRulesResponse?
        @Named("issueSources")
        public var issueSources: [Atlassian.Jira.GetIssueSourceResponse]?
        @Named("lastSaved")
        public var lastSaved: String?
        @Named("leadAccountId")
        public var leadAccountId: String?
        public var name: String?
        public var permissions: [Atlassian.Jira.GetPermissionResponse]?

        public init(
            id: Int64,
            scheduling: Atlassian.Jira.GetSchedulingResponse,
            status: Atlassian.Jira.GetPlanResponse.Status,
            crossProjectReleases: [Atlassian.Jira.GetCrossProjectReleaseResponse]? = nil,
            customFields: [Atlassian.Jira.GetCustomFieldResponse]? = nil,
            exclusionRules: Atlassian.Jira.GetExclusionRulesResponse? = nil,
            issueSources: [Atlassian.Jira.GetIssueSourceResponse]? = nil,
            lastSaved: String? = nil,
            leadAccountId: String? = nil,
            name: String? = nil,
            permissions: [Atlassian.Jira.GetPermissionResponse]? = nil
        ) {
            self.id = id
            self.scheduling = scheduling
            self.status = status
            self.crossProjectReleases = crossProjectReleases
            self.customFields = customFields
            self.exclusionRules = exclusionRules
            self.issueSources = issueSources
            self.lastSaved = lastSaved
            self.leadAccountId = leadAccountId
            self.name = name
            self.permissions = permissions
        }
    }
}

extension Atlassian.Jira.GetPlanResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Trashed": .trashed
            case "Archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .trashed: "Trashed"
        case .archived: "Archived"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.GetPlanResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case archived
        case other(String)
    }
}
