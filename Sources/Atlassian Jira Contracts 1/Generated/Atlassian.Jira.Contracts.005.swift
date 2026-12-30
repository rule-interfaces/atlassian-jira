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

extension AtlassianJiraContracts1.Agents.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts1.Agents.Sessions.Search.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AgentSessionSearchResponse
        }
    }
}

extension AtlassianJiraContracts1.Agents.Sessions.Search: HTTP.Interface {}

extension AtlassianJiraContracts1.Agents.Sessions.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/agents/sessions/search"
        HTTP.Body.json(AtlassianJiraContracts1.Agents.Sessions.Search.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Agents.Sessions.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Agents.Sessions.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("workItems")
        public var workItems: [Atlassian.Jira.AgentSessionSearchWorkItem]?

        public init(workItems: [Atlassian.Jira.AgentSessionSearchWorkItem]? = nil) {
            self.workItems = workItems
        }
    }
}
