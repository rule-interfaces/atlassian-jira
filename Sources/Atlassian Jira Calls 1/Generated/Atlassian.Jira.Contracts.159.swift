import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Myself: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var myself: Atlassian.Jira.Path.Myself { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Myself {
    public func get(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.User {
        try await self.contract.myself.get(AtlassianJiraContracts3.Myself.Request.GetQuery(expand: expand))
    }
}
