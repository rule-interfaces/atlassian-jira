public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct IssuetypeschemeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeSchemeId: Int64
    }
}

extension Atlassian.Jira.Path {
    public func issuetypescheme(_ issueTypeSchemeId: Int64) -> Atlassian.Jira.Path.IssuetypeschemeStep { .init(contract: contract, issueTypeSchemeId: issueTypeSchemeId) }
}

extension Atlassian.Jira.Path.IssuetypeschemeStep {
    public func update(defaultIssueTypeId: String? = nil, description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetypescheme.update(
            issueTypeSchemeId: self.issueTypeSchemeId,
            AtlassianJiraContracts2.Issuetypescheme.Request.Update(defaultIssueTypeId: defaultIssueTypeId, description: description, name: name)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.issuetypescheme.delete(issueTypeSchemeId: self.issueTypeSchemeId) }
}
