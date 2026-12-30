import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct DataPolicy: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var dataPolicy: Atlassian.Jira.Path.DataPolicy { .init(contract: contract) }
}

extension Atlassian.Jira.Path.DataPolicy {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkspaceDataPolicy { try await self.contract.dataPolicy.get() }
}
