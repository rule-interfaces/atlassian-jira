import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Status: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var status: Atlassian.Jira.Path.Status { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Status {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.StatusDetails] { try await self.contract.status.list() }
}
