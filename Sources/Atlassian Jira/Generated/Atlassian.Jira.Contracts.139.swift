public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping {
    public struct Default: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeScreenSchemeId: String
    }
}

extension Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping {
    public var `default`: Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping.Default { .init(contract: contract, issueTypeScreenSchemeId: issueTypeScreenSchemeId) }
}

extension Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping.Default {
    public func update(screenSchemeId: String) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetypescreenscheme.mapping.`default`.update(
            issueTypeScreenSchemeId: self.issueTypeScreenSchemeId,
            AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default.Request.Update(screenSchemeId: screenSchemeId)
        )
    }
}
