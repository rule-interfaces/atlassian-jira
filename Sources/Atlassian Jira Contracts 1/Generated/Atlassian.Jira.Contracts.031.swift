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
    public struct Move: Move.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts1.Bulk.Issues.Move.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Move: HTTP.Interface {}

extension AtlassianJiraContracts1.Bulk.Issues.Move.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/bulk/issues/move"
        HTTP.Body.json(AtlassianJiraContracts1.Bulk.Issues.Move.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Move {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Bulk.Issues.Move.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("sendBulkNotification")
        public var sendBulkNotification: Bool?
        @Named("targetToSourcesMapping")
        public var targetToSourcesMapping: [String: Atlassian.Jira.TargetToSourcesMapping]?

        public init(sendBulkNotification: Bool? = nil, targetToSourcesMapping: [String: Atlassian.Jira.TargetToSourcesMapping]? = nil) {
            self.sendBulkNotification = sendBulkNotification
            self.targetToSourcesMapping = targetToSourcesMapping
        }
    }
}
