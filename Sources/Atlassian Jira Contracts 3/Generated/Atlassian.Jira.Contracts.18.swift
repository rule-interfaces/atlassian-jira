public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Plans.Plan.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AtlassianValue: AtlassianValue.Interface, Sendable {
        public protocol Interface {
            func add(planId: Int64, _ request: AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Request.Add) async throws(Atlassian.Jira.Failure)
            func get(planId: Int64, atlassianTeamId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetAtlassianTeamResponse
            func update(planId: Int64, atlassianTeamId: String, _ request: [Atlassian.Jira.PatchOperation]) async throws(Atlassian.Jira.Failure)
            func delete(planId: Int64, atlassianTeamId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue: HTTP.Interface {}

extension AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/plans/plan"
        \.planId
        "team/atlassian"
        HTTP.Body.json(AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Request.Add.self)
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/plans/plan"
        \.planId
        "team/atlassian"
        \.atlassianTeamId
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/plans/plan"
        \.planId
        "team/atlassian"
        \.atlassianTeamId
        HTTP.Body.json([Atlassian.Jira.PatchOperation].self, type: "application", subtype: "json-patch+json")
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/plans/plan"
        \.planId
        "team/atlassian"
        \.atlassianTeamId
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue {
    public enum Request {}
}

extension AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("planningStyle")
        public var planningStyle: AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Request.Add.PlanningStyle
        public var capacity: Double?
        @Named("issueSourceId")
        public var issueSourceId: Int64?
        @Named("sprintLength")
        public var sprintLength: Int64?

        public init(
            id: String,
            planningStyle: AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Request.Add.PlanningStyle,
            capacity: Double? = nil,
            issueSourceId: Int64? = nil,
            sprintLength: Int64? = nil
        ) {
            self.id = id
            self.planningStyle = planningStyle
            self.capacity = capacity
            self.issueSourceId = issueSourceId
            self.sprintLength = sprintLength
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Request.Add.PlanningStyle {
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

extension AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Request.Add {
    public enum PlanningStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scrum
        case kanban
        case other(String)
    }
}
