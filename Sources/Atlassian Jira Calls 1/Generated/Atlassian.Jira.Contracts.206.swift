import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Projectvalidate {
    public struct ValidProjectKey: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Projectvalidate {
    public var validProjectKey: Atlassian.Jira.Path.Projectvalidate.ValidProjectKey { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Projectvalidate.ValidProjectKey {
    public func get(key: String? = nil) async throws(Atlassian.Jira.Failure) -> String {
        try await self.contract.projectvalidate.validProjectKey.get(AtlassianJiraContracts3.Projectvalidate.ValidProjectKey.Request.GetQuery(key: key))
    }
}
