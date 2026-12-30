public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Bulk.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transition: Transition.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts1.Bulk.Issues.Transition.RequestValues.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkTransitionGetAvailableTransitions
            func callAsFunction(_ request: AtlassianJiraContracts1.Bulk.Issues.Transition.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Transition: HTTP.Interface {}

extension AtlassianJiraContracts1.Bulk.Issues.Transition.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/bulk/issues/transition"
        HTTP.Query.form(AtlassianJiraContracts1.Bulk.Issues.Transition.RequestValues.GetQuery.self)
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Transition.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/bulk/issues/transition"
        HTTP.Body.json(AtlassianJiraContracts1.Bulk.Issues.Transition.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Transition {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Bulk.Issues.Transition.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("issueIdsOrKeys")
        public var issueIdsOrKeys: String
        @Named("endingBefore")
        public var endingBefore: String?
        @Named("startingAfter")
        public var startingAfter: String?

        public init(issueIdsOrKeys: String, endingBefore: String? = nil, startingAfter: String? = nil) {
            self.issueIdsOrKeys = issueIdsOrKeys
            self.endingBefore = endingBefore
            self.startingAfter = startingAfter
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Transition.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("bulkTransitionInputs")
        public var bulkTransitionInputs: [Atlassian.Jira.BulkTransitionSubmitInput]
        @Named("sendBulkNotification")
        public var sendBulkNotification: Bool?

        public init(bulkTransitionInputs: [Atlassian.Jira.BulkTransitionSubmitInput], sendBulkNotification: Bool? = nil) {
            self.bulkTransitionInputs = bulkTransitionInputs
            self.sendBulkNotification = sendBulkNotification
        }
    }
}
