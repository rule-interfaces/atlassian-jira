public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuetypeschemeStep {
    public struct Issuetype: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeSchemeId: Int64
    }
}

extension Atlassian.Jira.Path.IssuetypeschemeStep {
    public var issuetype: Atlassian.Jira.Path.IssuetypeschemeStep.Issuetype { .init(contract: contract, issueTypeSchemeId: issueTypeSchemeId) }
}

extension Atlassian.Jira.Path.IssuetypeschemeStep.Issuetype {
    public func update(issueTypeIds: [String]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetypescheme.issuetype.update(
            issueTypeSchemeId: self.issueTypeSchemeId,
            AtlassianJiraContracts2.Issuetypescheme.Issuetype.Request.Update(issueTypeIds: issueTypeIds)
        )
    }
}
