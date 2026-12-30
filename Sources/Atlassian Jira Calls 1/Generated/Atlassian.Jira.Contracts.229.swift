import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Statuscategory: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var statuscategory: Atlassian.Jira.Path.Statuscategory { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Statuscategory {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.StatusCategory] { try await self.contract.statuscategory.list() }
}
