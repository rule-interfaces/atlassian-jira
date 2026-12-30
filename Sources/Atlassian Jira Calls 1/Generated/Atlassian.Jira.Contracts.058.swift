import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Configuration: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var configuration: Atlassian.Jira.Path.Configuration { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Configuration {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Configuration { try await self.contract.configuration.get() }
}
