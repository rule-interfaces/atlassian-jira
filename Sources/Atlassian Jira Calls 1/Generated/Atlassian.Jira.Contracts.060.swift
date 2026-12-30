import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Configuration.Timetracking {
    public struct List: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Configuration.Timetracking {
    public var list: Atlassian.Jira.Path.Configuration.Timetracking.List { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Configuration.Timetracking.List {
    public func callAsFunction() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.TimeTrackingProvider] { try await self.contract.configuration.timetracking.list() }
}
