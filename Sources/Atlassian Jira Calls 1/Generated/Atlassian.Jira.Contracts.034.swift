import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Bulk.Issues {
    public struct Delete: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Bulk.Issues {
    public var delete: Atlassian.Jira.Path.Bulk.Issues.Delete { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Bulk.Issues.Delete {
    public func callAsFunction(selectedIssueIdsOrKeys: [String], sendBulkNotification: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation {
        try await self.contract.bulk.issues.delete(
            AtlassianJiraContracts1.Bulk.Issues.Delete.RequestValues.CallAsFunction(selectedIssueIdsOrKeys: selectedIssueIdsOrKeys, sendBulkNotification: sendBulkNotification)
        )
    }
}
