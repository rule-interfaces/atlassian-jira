import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct ServerInfo: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var serverInfo: Atlassian.Jira.Path.ServerInfo { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ServerInfo {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ServerInformation { try await self.contract.serverInfo.get() }
}
