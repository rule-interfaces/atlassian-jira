import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Webhook {
    public struct Refresh: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Webhook {
    public var refresh: Atlassian.Jira.Path.Webhook.Refresh { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Webhook.Refresh {
    public func callAsFunction(webhookIds: [Int64]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WebhooksExpirationDate {
        try await self.contract.webhook.refresh(AtlassianJiraContracts4.Webhook.Refresh.RequestValues.CallAsFunction(webhookIds: webhookIds))
    }
}
