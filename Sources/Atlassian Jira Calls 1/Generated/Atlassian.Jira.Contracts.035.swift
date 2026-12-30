import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Bulk.Issues {
    public struct Fields: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Bulk.Issues {
    public var fields: Atlassian.Jira.Path.Bulk.Issues.Fields { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Bulk.Issues.Fields {
    public func get(
        issueIdsOrKeys: String,
        searchText: String? = nil,
        endingBefore: String? = nil,
        startingAfter: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkEditGetFields {
        try await self.contract.bulk.issues.fields.get(
            AtlassianJiraContracts1.Bulk.Issues.Fields.Request.GetQuery(issueIdsOrKeys: issueIdsOrKeys, searchText: searchText, endingBefore: endingBefore, startingAfter: startingAfter)
        )
    }

    public func edit(
        editedFieldsInput: Atlassian.Jira.JiraIssueFields,
        selectedActions: [String],
        selectedIssueIdsOrKeys: [String],
        sendBulkNotification: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation {
        try await self.contract.bulk.issues.fields.edit(
            AtlassianJiraContracts1.Bulk.Issues.Fields.Request.Edit(
                editedFieldsInput: editedFieldsInput,
                selectedActions: selectedActions,
                selectedIssueIdsOrKeys: selectedIssueIdsOrKeys,
                sendBulkNotification: sendBulkNotification
            )
        )
    }
}
