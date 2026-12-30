public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct SecuritylevelStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path {
    public func securitylevel(_ id: String) -> Atlassian.Jira.Path.SecuritylevelStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.SecuritylevelStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecurityLevel { try await self.contract.securitylevel.get(id: self.id) }
}
