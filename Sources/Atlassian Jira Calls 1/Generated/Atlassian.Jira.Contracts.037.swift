import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Bulk.Issues {
    public struct Transition: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Bulk.Issues {
    public var transition: Atlassian.Jira.Path.Bulk.Issues.Transition { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Bulk.Issues.Transition {
    public func get(issueIdsOrKeys: String, endingBefore: String? = nil, startingAfter: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkTransitionGetAvailableTransitions {
        try await self.contract.bulk.issues.transition.get(
            AtlassianJiraContracts1.Bulk.Issues.Transition.RequestValues.GetQuery(issueIdsOrKeys: issueIdsOrKeys, endingBefore: endingBefore, startingAfter: startingAfter)
        )
    }

    public func callAsFunction(
        bulkTransitionInputs: [Atlassian.Jira.BulkTransitionSubmitInput],
        sendBulkNotification: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SubmittedBulkOperation {
        try await self.contract.bulk.issues.transition(
            AtlassianJiraContracts1.Bulk.Issues.Transition.RequestValues.CallAsFunction(bulkTransitionInputs: bulkTransitionInputs, sendBulkNotification: sendBulkNotification)
        )
    }
}
