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

extension AtlassianJiraContracts2.Jql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pdcleaner: Pdcleaner.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts2.Jql.Pdcleaner.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ConvertedJQLQueries
        }
    }
}

extension AtlassianJiraContracts2.Jql.Pdcleaner: HTTP.Interface {}

extension AtlassianJiraContracts2.Jql.Pdcleaner.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/jql/pdcleaner"
        HTTP.Body.json(AtlassianJiraContracts2.Jql.Pdcleaner.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Jql.Pdcleaner {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Jql.Pdcleaner.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("queryStrings")
        public var queryStrings: [String]?

        public init(queryStrings: [String]? = nil) {
            self.queryStrings = queryStrings
        }
    }
}
