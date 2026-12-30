import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue.CreatemetaStep {
    public struct IssuetypesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
        package let issueTypeId: String
    }
}

extension Atlassian.Jira.Path.Issue.CreatemetaStep {
    public func issuetypes(_ issueTypeId: String) -> Atlassian.Jira.Path.Issue.CreatemetaStep.IssuetypesStep { .init(contract: contract, projectIdOrKey: projectIdOrKey, issueTypeId: issueTypeId) }
}

extension Atlassian.Jira.Path.Issue.CreatemetaStep.IssuetypesStep {
    public func list(startAt: Int32? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfCreateMetaIssueTypeWithField {
        try await self.contract.issue.createmeta.issuetypes.list(
            projectIdOrKey: self.projectIdOrKey,
            issueTypeId: self.issueTypeId,
            AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.Request.ListProjectIdOrKeyIssueTypeIdQuery(startAt: startAt, maxResults: maxResults)
        )
    }
}
