public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unarchive: Unarchive.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts2.Issue.Unarchive.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueArchivalSyncResponse
        }
    }
}

extension AtlassianJiraContracts2.Issue.Unarchive: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Unarchive.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issue/unarchive"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Unarchive.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Issue.Unarchive {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Issue.Unarchive.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("issueIdsOrKeys")
        public var issueIdsOrKeys: [String]?

        public init(issueIdsOrKeys: [String]? = nil) {
            self.issueIdsOrKeys = issueIdsOrKeys
        }
    }
}
