import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Webhook {
    public struct Failed: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Webhook {
    public var failed: Atlassian.Jira.Path.Webhook.Failed { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Webhook.Failed {
    public func list(maxResults: Int32? = nil, after: Int64? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FailedWebhooks {
        try await self.contract.webhook.failed.list(AtlassianJiraContracts4.Webhook.Failed.Request.ListQuery(maxResults: maxResults, after: after))
    }
}
