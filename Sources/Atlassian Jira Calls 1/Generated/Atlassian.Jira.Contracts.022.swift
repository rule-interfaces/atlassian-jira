import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Applicationrole: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var applicationrole: Atlassian.Jira.Path.Applicationrole { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Applicationrole {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ApplicationRole] { try await self.contract.applicationrole.list() }
}
