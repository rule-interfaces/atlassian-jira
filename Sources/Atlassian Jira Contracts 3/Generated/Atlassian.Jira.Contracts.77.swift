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
    public struct Move: Move.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts3.Resolution.Move.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Resolution.Move: HTTP.Interface {}

extension AtlassianJiraContracts3.Resolution.Move.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/resolution/move"
        HTTP.Body.json(AtlassianJiraContracts3.Resolution.Move.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts3.Resolution.Move {
    public enum RequestValues {}
}

extension AtlassianJiraContracts3.Resolution.Move.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        public var after: String?
        public var position: String?

        public init(ids: [String], after: String? = nil, position: String? = nil) {
            self.ids = ids
            self.after = after
            self.position = position
        }
    }
}
