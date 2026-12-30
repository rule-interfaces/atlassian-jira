public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct IssuetypescreenschemeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeScreenSchemeId: String
    }
}

extension Atlassian.Jira.Path {
    public func issuetypescreenscheme(_ issueTypeScreenSchemeId: String) -> Atlassian.Jira.Path.IssuetypescreenschemeStep {
        .init(contract: contract, issueTypeScreenSchemeId: issueTypeScreenSchemeId)
    }
}

extension Atlassian.Jira.Path.IssuetypescreenschemeStep {
    public func update(description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetypescreenscheme.update(
            issueTypeScreenSchemeId: self.issueTypeScreenSchemeId,
            AtlassianJiraContracts2.Issuetypescreenscheme.Request.Update(description: description, name: name)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.issuetypescreenscheme.delete(issueTypeScreenSchemeId: self.issueTypeScreenSchemeId) }
}
