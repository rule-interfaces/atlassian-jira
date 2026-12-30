import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path.Screens {
    public struct Tabs: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Screens {
    public var tabs: Atlassian.Jira.Path.Screens.Tabs { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Screens.Tabs {
    public func get(screenId: [Int64]? = nil, tabId: [Int64]? = nil, startAt: Int64? = nil, maxResult: Int32? = nil) async throws(Atlassian.Jira.Failure) -> JSON {
        try await self.contract.screens.tabs.get(AtlassianJiraContracts3.Screens.Tabs.Request.GetQuery(screenId: screenId, tabId: tabId, startAt: startAt, maxResult: maxResult))
    }
}
