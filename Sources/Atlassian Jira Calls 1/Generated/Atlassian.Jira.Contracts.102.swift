import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Instance {
    public struct License: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Instance {
    public var license: Atlassian.Jira.Path.Instance.License { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Instance.License {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.License { try await self.contract.instance.license.get() }
}
