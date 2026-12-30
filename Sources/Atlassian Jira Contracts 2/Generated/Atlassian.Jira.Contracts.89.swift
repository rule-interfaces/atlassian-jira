public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Jql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sanitize: Sanitize.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts2.Jql.Sanitize.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SanitizedJqlQueries
        }
    }
}

extension AtlassianJiraContracts2.Jql.Sanitize: HTTP.Interface {}

extension AtlassianJiraContracts2.Jql.Sanitize.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/jql/sanitize"
        HTTP.Body.json(AtlassianJiraContracts2.Jql.Sanitize.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Jql.Sanitize {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Jql.Sanitize.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var queries: [Atlassian.Jira.JqlQueryToSanitize]

        public init(queries: [Atlassian.Jira.JqlQueryToSanitize]) {
            self.queries = queries
        }
    }
}
