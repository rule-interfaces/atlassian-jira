public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Filter {
    public struct DefaultShareScope: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Filter {
    public var defaultShareScope: Atlassian.Jira.Path.Filter.DefaultShareScope { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Filter.DefaultShareScope {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DefaultShareScope { try await self.contract.filter.defaultShareScope.get() }

    public func set(scope: AtlassianJiraContracts2.Filter.DefaultShareScope.Request.Set.Scope) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DefaultShareScope {
        try await self.contract.filter.defaultShareScope.set(AtlassianJiraContracts2.Filter.DefaultShareScope.Request.Set(scope: scope))
    }
}
