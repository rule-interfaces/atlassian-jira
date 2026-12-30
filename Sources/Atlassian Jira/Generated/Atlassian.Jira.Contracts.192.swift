public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct StatusStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let idOrName: String
    }
}

extension Atlassian.Jira.Path {
    public func status(_ idOrName: String) -> Atlassian.Jira.Path.StatusStep { .init(contract: contract, idOrName: idOrName) }
}

extension Atlassian.Jira.Path.StatusStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StatusDetails { try await self.contract.status.get(idOrName: self.idOrName) }
}
