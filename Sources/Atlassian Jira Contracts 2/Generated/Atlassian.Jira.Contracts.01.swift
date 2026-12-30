public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Filter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultShareScope: DefaultShareScope.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DefaultShareScope
            func set(_ request: AtlassianJiraContracts2.Filter.DefaultShareScope.Request.Set) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DefaultShareScope
        }
    }
}

extension AtlassianJiraContracts2.Filter.DefaultShareScope: HTTP.Interface {}

extension AtlassianJiraContracts2.Filter.DefaultShareScope.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/filter/defaultShareScope"
    }
}

extension AtlassianJiraContracts2.Filter.DefaultShareScope.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/filter/defaultShareScope"
        HTTP.Body.json(AtlassianJiraContracts2.Filter.DefaultShareScope.Request.Set.self)
    }
}

extension AtlassianJiraContracts2.Filter.DefaultShareScope {
    public enum Request {}
}

extension AtlassianJiraContracts2.Filter.DefaultShareScope.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var scope: AtlassianJiraContracts2.Filter.DefaultShareScope.Request.Set.Scope

        public init(scope: AtlassianJiraContracts2.Filter.DefaultShareScope.Request.Set.Scope) {
            self.scope = scope
        }
    }
}

extension AtlassianJiraContracts2.Filter.DefaultShareScope.Request.Set.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "AUTHENTICATED": .authenticated
            case "PRIVATE": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .authenticated: "AUTHENTICATED"
        case .`private`: "PRIVATE"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts2.Filter.DefaultShareScope.Request.Set {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case authenticated
        case `private`
        case other(String)
    }
}
