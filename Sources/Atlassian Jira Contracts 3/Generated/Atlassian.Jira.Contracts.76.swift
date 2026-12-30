public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Resolution {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func set(_ request: AtlassianJiraContracts3.Resolution.Default.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Resolution.Default: HTTP.Interface {}

extension AtlassianJiraContracts3.Resolution.Default.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/resolution/default"
        HTTP.Body.json(AtlassianJiraContracts3.Resolution.Default.Request.Set.self)
    }
}

extension AtlassianJiraContracts3.Resolution.Default {
    public enum Request {}
}

extension AtlassianJiraContracts3.Resolution.Default.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
