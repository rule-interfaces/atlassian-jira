public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.IssuetypescreenschemeStep {
    public struct Mapping: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeScreenSchemeId: String
    }
}

extension Atlassian.Jira.Path.IssuetypescreenschemeStep {
    public var mapping: Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping { .init(contract: contract, issueTypeScreenSchemeId: issueTypeScreenSchemeId) }
}

extension Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping {
    public func update(issueTypeMappings: [Atlassian.Jira.IssueTypeScreenSchemeMapping]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetypescreenscheme.mapping.update(
            issueTypeScreenSchemeId: self.issueTypeScreenSchemeId,
            AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Request.Update(issueTypeMappings: issueTypeMappings)
        )
    }
}
