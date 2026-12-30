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
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts1.Bulk.Issues.Delete.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Delete: HTTP.Interface {}

extension AtlassianJiraContracts1.Bulk.Issues.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/bulk/issues/delete"
        HTTP.Body.json(AtlassianJiraContracts1.Bulk.Issues.Delete.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Delete {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Bulk.Issues.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("selectedIssueIdsOrKeys")
        public var selectedIssueIdsOrKeys: [String]
        @Named("sendBulkNotification")
        public var sendBulkNotification: Bool?

        public init(selectedIssueIdsOrKeys: [String], sendBulkNotification: Bool? = nil) {
            self.selectedIssueIdsOrKeys = selectedIssueIdsOrKeys
            self.sendBulkNotification = sendBulkNotification
        }
    }
}
