import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPlanOnlyTeamResponse: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        @Named("planningStyle")
        public var planningStyle: Atlassian.Jira.GetPlanOnlyTeamResponse.PlanningStyle
        public var capacity: Double?
        @Named("issueSourceId")
        public var issueSourceId: Int64?
        @Named("memberAccountIds")
        public var memberAccountIds: [String]?
        @Named("sprintLength")
        public var sprintLength: Int64?

        public init(
            id: Int64,
            name: String,
            planningStyle: Atlassian.Jira.GetPlanOnlyTeamResponse.PlanningStyle,
            capacity: Double? = nil,
            issueSourceId: Int64? = nil,
            memberAccountIds: [String]? = nil,
            sprintLength: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.planningStyle = planningStyle
            self.capacity = capacity
            self.issueSourceId = issueSourceId
            self.memberAccountIds = memberAccountIds
            self.sprintLength = sprintLength
        }
    }
}

extension Atlassian.Jira.GetPlanOnlyTeamResponse.PlanningStyle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Scrum": .scrum
            case "Kanban": .kanban
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scrum: "Scrum"
        case .kanban: "Kanban"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.GetPlanOnlyTeamResponse {
    public enum PlanningStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scrum
        case kanban
        case other(String)
    }
}
