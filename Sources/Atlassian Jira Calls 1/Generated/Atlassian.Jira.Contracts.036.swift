import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Bulk.Issues {
    public struct Move: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Bulk.Issues {
    public var move: Atlassian.Jira.Path.Bulk.Issues.Move { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Bulk.Issues.Move {
    public func callAsFunction(
        sendBulkNotification: Bool? = nil,
        targetToSourcesMapping: [String: Atlassian.Jira.TargetToSourcesMapping]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation {
        try await self.contract.bulk.issues.move(
            AtlassianJiraContracts1.Bulk.Issues.Move.RequestValues.CallAsFunction(sendBulkNotification: sendBulkNotification, targetToSourcesMapping: targetToSourcesMapping)
        )
    }
}
