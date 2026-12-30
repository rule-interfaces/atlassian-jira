public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct ApplicationroleStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let key: String
    }
}

extension Atlassian.Jira.Path {
    public func applicationrole(_ key: String) -> Atlassian.Jira.Path.ApplicationroleStep { .init(contract: contract, key: key) }
}

extension Atlassian.Jira.Path.ApplicationroleStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ApplicationRole { try await self.contract.applicationrole.get(key: self.key) }
}
