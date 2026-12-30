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

extension AtlassianJiraContracts1.Bulk.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unwatch: Unwatch.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts1.Bulk.Issues.Unwatch.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Unwatch: HTTP.Interface {}

extension AtlassianJiraContracts1.Bulk.Issues.Unwatch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/bulk/issues/unwatch"
        HTTP.Body.json(AtlassianJiraContracts1.Bulk.Issues.Unwatch.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Unwatch {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Bulk.Issues.Unwatch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("selectedIssueIdsOrKeys")
        public var selectedIssueIdsOrKeys: [String]

        public init(selectedIssueIdsOrKeys: [String]) {
            self.selectedIssueIdsOrKeys = selectedIssueIdsOrKeys
        }
    }
}
