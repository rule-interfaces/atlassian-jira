public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping {
    public struct Remove: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeScreenSchemeId: String
    }
}

extension Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping {
    public var remove: Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping.Remove { .init(contract: contract, issueTypeScreenSchemeId: issueTypeScreenSchemeId) }
}

extension Atlassian.Jira.Path.IssuetypescreenschemeStep.Mapping.Remove {
    public func callAsFunction(issueTypeIds: [String]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetypescreenscheme.mapping.remove(
            issueTypeScreenSchemeId: self.issueTypeScreenSchemeId,
            AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Remove.RequestValues.CallAsFunction(issueTypeIds: issueTypeIds)
        )
    }
}
