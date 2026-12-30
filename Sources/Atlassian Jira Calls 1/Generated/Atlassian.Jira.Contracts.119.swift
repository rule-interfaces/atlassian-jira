import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue.CreatemetaStep {
    public struct Issuetypes: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.Issue.CreatemetaStep {
    public var issuetypes: Atlassian.Jira.Path.Issue.CreatemetaStep.Issuetypes { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.Issue.CreatemetaStep.Issuetypes {
    public func list(startAt: Int32? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfCreateMetaIssueTypes {
        try await self.contract.issue.createmeta.issuetypes.list(
            projectIdOrKey: self.projectIdOrKey,
            AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.Request.ListProjectIdOrKeyQuery(startAt: startAt, maxResults: maxResults)
        )
    }
}
