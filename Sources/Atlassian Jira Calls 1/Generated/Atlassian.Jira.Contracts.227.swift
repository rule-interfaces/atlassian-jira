import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Settings {
    public struct Columns: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Settings {
    public var columns: Atlassian.Jira.Path.Settings.Columns { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Settings.Columns {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ColumnItem] { try await self.contract.settings.columns.list() }

    public func set(columns: [String]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.settings.columns.set(AtlassianJiraContracts4.Settings.Columns.Request.Set(columns: columns))
    }
}
