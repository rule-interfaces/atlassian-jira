public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.FilterStep {
    public struct Columns: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.FilterStep {
    public var columns: Atlassian.Jira.Path.FilterStep.Columns { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FilterStep.Columns {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ColumnItem] { try await self.contract.filter.columns.list(id: self.id) }

    public func set(columns: [String]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.filter.columns.set(id: self.id, AtlassianJiraContracts2.Filter.Columns.Request.Set(columns: columns))
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.filter.columns.delete(id: self.id) }
}
