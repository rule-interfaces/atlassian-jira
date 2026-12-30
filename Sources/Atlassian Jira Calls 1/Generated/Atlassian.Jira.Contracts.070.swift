import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Events: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var events: Atlassian.Jira.Path.Events { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Events {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.IssueEvent] { try await self.contract.events.list() }
}
