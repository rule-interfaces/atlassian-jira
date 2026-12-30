import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Dashboard {
    public struct Gadgets: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Dashboard {
    public var gadgets: Atlassian.Jira.Path.Dashboard.Gadgets { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Dashboard.Gadgets {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AvailableDashboardGadgetsResponse { try await self.contract.dashboard.gadgets.list() }
}
