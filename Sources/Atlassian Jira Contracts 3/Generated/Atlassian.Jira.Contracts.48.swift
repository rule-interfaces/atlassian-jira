public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func list(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContainerForProjectFeatures
            func update(
                projectIdOrKey: String,
                featureKey: String,
                _ request: AtlassianJiraContracts3.Project.Features.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContainerForProjectFeatures
        }
    }
}

extension AtlassianJiraContracts3.Project.Features: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Features.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "features"
    }
}

extension AtlassianJiraContracts3.Project.Features.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/project"
        \.projectIdOrKey
        "features"
        \.featureKey
        HTTP.Body.json(AtlassianJiraContracts3.Project.Features.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Project.Features {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Features.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var state: AtlassianJiraContracts3.Project.Features.Request.Update.State?

        public init(state: AtlassianJiraContracts3.Project.Features.Request.Update.State? = nil) {
            self.state = state
        }
    }
}

extension AtlassianJiraContracts3.Project.Features.Request.Update.State {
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

extension AtlassianJiraContracts3.Project.Features.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case comingSoon
        case other(String)
    }
}
