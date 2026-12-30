public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Mypreferences: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var mypreferences: Atlassian.Jira.Path.Mypreferences { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Mypreferences {
    public func get(key: String) async throws(Atlassian.Jira.Failure) -> String { try await self.contract.mypreferences.get(AtlassianJiraContracts3.Mypreferences.Request.GetQuery(key: key)) }

    public func set(_ query: AtlassianJiraContracts3.Mypreferences.Request.SetQuery, _ request: String) async throws(Atlassian.Jira.Failure) {
        try await self.contract.mypreferences.set(query, request)
    }

    public func delete(key: String) async throws(Atlassian.Jira.Failure) { try await self.contract.mypreferences.delete(AtlassianJiraContracts3.Mypreferences.Request.DeleteQuery(key: key)) }
}
