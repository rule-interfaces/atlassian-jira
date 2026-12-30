import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Projectvalidate {
    public struct Key: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Projectvalidate {
    public var key: Atlassian.Jira.Path.Projectvalidate.Key { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Projectvalidate.Key {
    public func get(key: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ErrorCollection {
        try await self.contract.projectvalidate.key.get(AtlassianJiraContracts3.Projectvalidate.Key.Request.GetQuery(key: key))
    }
}
