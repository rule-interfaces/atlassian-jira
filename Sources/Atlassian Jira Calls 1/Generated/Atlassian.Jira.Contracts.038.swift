import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Bulk.Issues {
    public struct Unwatch: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Bulk.Issues {
    public var unwatch: Atlassian.Jira.Path.Bulk.Issues.Unwatch { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Bulk.Issues.Unwatch {
    public func callAsFunction(selectedIssueIdsOrKeys: [String]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation {
        try await self.contract.bulk.issues.unwatch(AtlassianJiraContracts1.Bulk.Issues.Unwatch.RequestValues.CallAsFunction(selectedIssueIdsOrKeys: selectedIssueIdsOrKeys))
    }
}
