public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuetypescreenschemeStep {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeScreenSchemeId: String
    }
}

extension Atlassian.Jira.Path.IssuetypescreenschemeStep {
    public var project: Atlassian.Jira.Path.IssuetypescreenschemeStep.Project { .init(contract: contract, issueTypeScreenSchemeId: issueTypeScreenSchemeId) }
}

extension Atlassian.Jira.Path.IssuetypescreenschemeStep.Project {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, query: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectDetailsPage {
        try await self.contract.issuetypescreenscheme.project.list(
            issueTypeScreenSchemeId: self.issueTypeScreenSchemeId,
            AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request.ListIssueTypeScreenSchemeIdQuery(startAt: startAt, maxResults: maxResults, query: query)
        )
    }
}
