public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct StatuscategoryStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let idOrKey: String
    }
}

extension Atlassian.Jira.Path {
    public func statuscategory(_ idOrKey: String) -> Atlassian.Jira.Path.StatuscategoryStep { .init(contract: contract, idOrKey: idOrKey) }
}

extension Atlassian.Jira.Path.StatuscategoryStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StatusCategory { try await self.contract.statuscategory.get(idOrKey: self.idOrKey) }
}
