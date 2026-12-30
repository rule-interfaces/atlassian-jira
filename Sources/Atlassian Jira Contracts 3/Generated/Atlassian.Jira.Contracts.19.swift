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
    public struct Planonly: Planonly.Interface, Sendable {
        public protocol Interface {
            func create(planId: Int64, _ request: AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Request.Create) async throws(Atlassian.Jira.Failure) -> Int64
            func get(planId: Int64, planOnlyTeamId: Int64) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetPlanOnlyTeamResponse
            func update(planId: Int64, planOnlyTeamId: Int64, _ request: [Atlassian.Jira.PatchOperation]) async throws(Atlassian.Jira.Failure)
            func delete(planId: Int64, planOnlyTeamId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.Planonly: HTTP.Interface {}

extension AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/plans/plan"
        \.planId
        "team/planonly"
        HTTP.Body.json(AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/plans/plan"
        \.planId
        "team/planonly"
        \.planOnlyTeamId
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/plans/plan"
        \.planId
        "team/planonly"
        \.planOnlyTeamId
        HTTP.Body.json([Atlassian.Jira.PatchOperation].self, type: "application", subtype: "json-patch+json")
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/plans/plan"
        \.planId
        "team/planonly"
        \.planOnlyTeamId
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.Planonly {
    public enum Request {}
}

extension AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("planningStyle")
        public var planningStyle: AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Request.Create.PlanningStyle
        public var capacity: Double?
        @Named("issueSourceId")
        public var issueSourceId: Int64?
        @Named("memberAccountIds")
        public var memberAccountIds: [String]?
        @Named("sprintLength")
        public var sprintLength: Int64?

        public init(
            name: String,
            planningStyle: AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Request.Create.PlanningStyle,
            capacity: Double? = nil,
            issueSourceId: Int64? = nil,
            memberAccountIds: [String]? = nil,
            sprintLength: Int64? = nil
        ) {
            self.name = name
            self.planningStyle = planningStyle
            self.capacity = capacity
            self.issueSourceId = issueSourceId
            self.memberAccountIds = memberAccountIds
            self.sprintLength = sprintLength
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Request.Create.PlanningStyle {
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

extension AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Request.Create {
    public enum PlanningStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scrum
        case kanban
        case other(String)
    }
}
