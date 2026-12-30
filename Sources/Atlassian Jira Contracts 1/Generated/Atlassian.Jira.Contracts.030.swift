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
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts1.Bulk.Issues.Fields.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkEditGetFields
            func edit(_ request: AtlassianJiraContracts1.Bulk.Issues.Fields.Request.Edit) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Fields: HTTP.Interface {}

extension AtlassianJiraContracts1.Bulk.Issues.Fields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/bulk/issues/fields"
        HTTP.Query.form(AtlassianJiraContracts1.Bulk.Issues.Fields.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Fields.Edit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/bulk/issues/fields"
        HTTP.Body.json(AtlassianJiraContracts1.Bulk.Issues.Fields.Request.Edit.self)
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Fields {
    public enum Request {}
}

extension AtlassianJiraContracts1.Bulk.Issues.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("issueIdsOrKeys")
        public var issueIdsOrKeys: String
        @Named("searchText")
        public var searchText: String?
        @Named("endingBefore")
        public var endingBefore: String?
        @Named("startingAfter")
        public var startingAfter: String?

        public init(issueIdsOrKeys: String, searchText: String? = nil, endingBefore: String? = nil, startingAfter: String? = nil) {
            self.issueIdsOrKeys = issueIdsOrKeys
            self.searchText = searchText
            self.endingBefore = endingBefore
            self.startingAfter = startingAfter
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Issues.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Edit: Hashable, Sendable, JSON.Coded {
        @Named("editedFieldsInput")
        public var editedFieldsInput: Atlassian.Jira.JiraIssueFields
        @Named("selectedActions")
        public var selectedActions: [String]
        @Named("selectedIssueIdsOrKeys")
        public var selectedIssueIdsOrKeys: [String]
        @Named("sendBulkNotification")
        public var sendBulkNotification: Bool?

        public init(editedFieldsInput: Atlassian.Jira.JiraIssueFields, selectedActions: [String], selectedIssueIdsOrKeys: [String], sendBulkNotification: Bool? = nil) {
            self.editedFieldsInput = editedFieldsInput
            self.selectedActions = selectedActions
            self.selectedIssueIdsOrKeys = selectedIssueIdsOrKeys
            self.sendBulkNotification = sendBulkNotification
        }
    }
}
