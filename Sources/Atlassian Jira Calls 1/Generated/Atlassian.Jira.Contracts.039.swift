import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Bulk.Issues {
    public struct Watch: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Bulk.Issues {
    public var watch: Atlassian.Jira.Path.Bulk.Issues.Watch { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Bulk.Issues.Watch {
    public func callAsFunction(selectedIssueIdsOrKeys: [String]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation {
        try await self.contract.bulk.issues.watch(AtlassianJiraContracts1.Bulk.Issues.Watch.RequestValues.CallAsFunction(selectedIssueIdsOrKeys: selectedIssueIdsOrKeys))
    }
}
