import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtlassianTeamResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("planningStyle")
        public var planningStyle: Atlassian.Jira.GetAtlassianTeamResponse.PlanningStyle
        public var capacity: Double?
        @Named("issueSourceId")
        public var issueSourceId: Int64?
        @Named("sprintLength")
        public var sprintLength: Int64?

        public init(id: String, planningStyle: Atlassian.Jira.GetAtlassianTeamResponse.PlanningStyle, capacity: Double? = nil, issueSourceId: Int64? = nil, sprintLength: Int64? = nil) {
            self.id = id
            self.planningStyle = planningStyle
            self.capacity = capacity
            self.issueSourceId = issueSourceId
            self.sprintLength = sprintLength
        }
    }
}

extension Atlassian.Jira.GetAtlassianTeamResponse.PlanningStyle {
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

extension Atlassian.Jira.GetAtlassianTeamResponse {
    public enum PlanningStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scrum
        case kanban
        case other(String)
    }
}
