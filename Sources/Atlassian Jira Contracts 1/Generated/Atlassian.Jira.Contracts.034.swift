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
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts1.Bulk.Issues.Watch.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Watch: HTTP.Interface {}

extension AtlassianJiraContracts1.Bulk.Issues.Watch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/bulk/issues/watch"
        HTTP.Body.json(AtlassianJiraContracts1.Bulk.Issues.Watch.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Watch {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Bulk.Issues.Watch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("selectedIssueIdsOrKeys")
        public var selectedIssueIdsOrKeys: [String]

        public init(selectedIssueIdsOrKeys: [String]) {
            self.selectedIssueIdsOrKeys = selectedIssueIdsOrKeys
        }
    }
}
