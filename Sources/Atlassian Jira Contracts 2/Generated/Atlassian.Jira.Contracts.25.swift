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
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func matching(_ request: AtlassianJiraContracts2.Issue.Archive.RequestValues.Matching) async throws(Atlassian.Jira.Failure) -> String
            func callAsFunction(_ request: AtlassianJiraContracts2.Issue.Archive.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueArchivalSyncResponse
        }
    }
}

extension AtlassianJiraContracts2.Issue.Archive: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Archive.Matching: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue/archive"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Archive.RequestValues.Matching.self)
    }
}

extension AtlassianJiraContracts2.Issue.Archive.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issue/archive"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Archive.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Issue.Archive {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Issue.Archive.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matching: Hashable, Sendable, JSON.Coded {
        public var jql: String?

        public init(jql: String? = nil) {
            self.jql = jql
        }
    }
}

extension AtlassianJiraContracts2.Issue.Archive.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("issueIdsOrKeys")
        public var issueIdsOrKeys: [String]?

        public init(issueIdsOrKeys: [String]? = nil) {
            self.issueIdsOrKeys = issueIdsOrKeys
        }
    }
}
