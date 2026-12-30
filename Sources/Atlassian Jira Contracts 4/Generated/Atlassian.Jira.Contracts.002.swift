public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApproximateCount: ApproximateCount.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts4.Search.ApproximateCount.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JQLCountResults
        }
    }
}

extension AtlassianJiraContracts4.Search.ApproximateCount: HTTP.Interface {}

extension AtlassianJiraContracts4.Search.ApproximateCount.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/search/approximate-count"
        HTTP.Body.json(AtlassianJiraContracts4.Search.ApproximateCount.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts4.Search.ApproximateCount {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Search.ApproximateCount.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var jql: String?

        public init(jql: String? = nil) {
            self.jql = jql
        }
    }
}
