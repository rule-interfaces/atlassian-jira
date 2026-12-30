public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuetypeschemeStep {
    public struct IssuetypeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeSchemeId: Int64
        package let issueTypeId: Int64
    }
}

extension Atlassian.Jira.Path.IssuetypeschemeStep {
    public func issuetype(_ issueTypeId: Int64) -> Atlassian.Jira.Path.IssuetypeschemeStep.IssuetypeStep { .init(contract: contract, issueTypeSchemeId: issueTypeSchemeId, issueTypeId: issueTypeId) }
}

extension Atlassian.Jira.Path.IssuetypeschemeStep.IssuetypeStep {
    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.issuetypescheme.issuetype.delete(issueTypeSchemeId: self.issueTypeSchemeId, issueTypeId: self.issueTypeId) }
}
