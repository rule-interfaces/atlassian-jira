public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPlanResponseForPage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("scenarioId")
        public var scenarioId: String
        public var status: Atlassian.Jira.GetPlanResponseForPage.Status
        @Named("issueSources")
        public var issueSources: [Atlassian.Jira.GetIssueSourceResponse]?

        public init(id: String, name: String, scenarioId: String, status: Atlassian.Jira.GetPlanResponseForPage.Status, issueSources: [Atlassian.Jira.GetIssueSourceResponse]? = nil) {
            self.id = id
            self.name = name
            self.scenarioId = scenarioId
            self.status = status
            self.issueSources = issueSources
        }
    }
}

extension Atlassian.Jira.GetPlanResponseForPage.Status {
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

extension Atlassian.Jira.GetPlanResponseForPage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case trashed
        case archived
        case other(String)
    }
}
