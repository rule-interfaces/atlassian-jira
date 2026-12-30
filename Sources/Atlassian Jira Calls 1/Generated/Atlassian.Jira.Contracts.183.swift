import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Priority {
    public struct Move: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Priority {
    public var move: Atlassian.Jira.Path.Priority.Move { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Priority.Move {
    public func callAsFunction(ids: [String], after: String? = nil, position: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.priority.move(AtlassianJiraContracts3.Priority.Move.RequestValues.CallAsFunction(ids: ids, after: after, position: position))
    }
}
