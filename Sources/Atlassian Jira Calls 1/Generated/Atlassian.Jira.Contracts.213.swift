import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Resolution {
    public struct Move: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Resolution {
    public var move: Atlassian.Jira.Path.Resolution.Move { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Resolution.Move {
    public func callAsFunction(ids: [String], after: String? = nil, position: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.resolution.move(AtlassianJiraContracts3.Resolution.Move.RequestValues.CallAsFunction(ids: ids, after: after, position: position))
    }
}
