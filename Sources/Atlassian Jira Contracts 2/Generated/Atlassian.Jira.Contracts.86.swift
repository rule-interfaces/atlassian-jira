public import Atlassian_Jira_Types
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
    public struct Match: Match.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts2.Jql.Match.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueMatches
        }
    }
}

extension AtlassianJiraContracts2.Jql.Match: HTTP.Interface {}

extension AtlassianJiraContracts2.Jql.Match.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/jql/match"
        HTTP.Body.json(AtlassianJiraContracts2.Jql.Match.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Jql.Match {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Jql.Match.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("issueIds")
        public var issueIds: [Int64]
        public var jqls: [String]

        public init(issueIds: [Int64], jqls: [String]) {
            self.issueIds = issueIds
            self.jqls = jqls
        }
    }
}
