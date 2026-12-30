import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Webhook: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var webhook: Atlassian.Jira.Path.Webhook { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Webhook {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WebhookPage {
        try await self.contract.webhook.list(AtlassianJiraContracts4.Webhook.Request.ListQuery(startAt: startAt, maxResults: maxResults))
    }

    public func create(url: String, webhooks: [Atlassian.Jira.WebhookDetails]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContainerForRegisteredWebhooks {
        try await self.contract.webhook.create(AtlassianJiraContracts4.Webhook.Request.Create(url: url, webhooks: webhooks))
    }

    public func delete(webhookIds: [Int64]) async throws(Atlassian.Jira.Failure) { try await self.contract.webhook.delete(AtlassianJiraContracts4.Webhook.Request.Delete(webhookIds: webhookIds)) }
}
