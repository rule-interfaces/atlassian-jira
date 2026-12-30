public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwimlanesPayload: Hashable, Sendable, JSON.Coded {
        @Named("customSwimlanes")
        public var customSwimlanes: [Atlassian.Jira.SwimlanePayload]?
        @Named("defaultCustomSwimlaneName")
        public var defaultCustomSwimlaneName: String?
        @Named("swimlaneStrategy")
        public var swimlaneStrategy: Atlassian.Jira.SwimlanesPayload.SwimlaneStrategy?

        public init(customSwimlanes: [Atlassian.Jira.SwimlanePayload]? = nil, defaultCustomSwimlaneName: String? = nil, swimlaneStrategy: Atlassian.Jira.SwimlanesPayload.SwimlaneStrategy? = nil) {
            self.customSwimlanes = customSwimlanes
            self.defaultCustomSwimlaneName = defaultCustomSwimlaneName
            self.swimlaneStrategy = swimlaneStrategy
        }
    }
}

extension Atlassian.Jira.SwimlanesPayload.SwimlaneStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "custom": .custom
            case "parentChild": .parentChild
            case "assignee": .assignee
            case "assigneeUnassignedFirst": .assigneeUnassignedFirst
            case "epic": .epic
            case "project": .project
            case "issueparent": .issueparent
            case "issuechildren": .issuechildren
            case "request_type": .requestType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .custom: "custom"
        case .parentChild: "parentChild"
        case .assignee: "assignee"
        case .assigneeUnassignedFirst: "assigneeUnassignedFirst"
        case .epic: "epic"
        case .project: "project"
        case .issueparent: "issueparent"
        case .issuechildren: "issuechildren"
        case .requestType: "request_type"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.SwimlanesPayload {
    public enum SwimlaneStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case custom
        case parentChild
        case assignee
        case assigneeUnassignedFirst
        case epic
        case project
        case issueparent
        case issuechildren
        case requestType
        case other(String)
    }
}
