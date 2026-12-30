public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuetypeschemeStep.Issuetype {
    public struct Move: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeSchemeId: Int64
    }
}

extension Atlassian.Jira.Path.IssuetypeschemeStep.Issuetype {
    public var move: Atlassian.Jira.Path.IssuetypeschemeStep.Issuetype.Move { .init(contract: contract, issueTypeSchemeId: issueTypeSchemeId) }
}

extension Atlassian.Jira.Path.IssuetypeschemeStep.Issuetype.Move {
    public func callAsFunction(
        issueTypeIds: [String],
        after: String? = nil,
        position: AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.RequestValues.CallAsFunction.Position? = nil
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetypescheme.issuetype.move(
            issueTypeSchemeId: self.issueTypeSchemeId,
            AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.RequestValues.CallAsFunction(issueTypeIds: issueTypeIds, after: after, position: position)
        )
    }
}
