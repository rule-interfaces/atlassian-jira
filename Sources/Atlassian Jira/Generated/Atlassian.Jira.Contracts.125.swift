public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuesecurityschemesStep {
    public struct Members: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: String
    }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep {
    public var members: Atlassian.Jira.Path.IssuesecurityschemesStep.Members { .init(contract: contract, schemeId: schemeId) }
}

extension Atlassian.Jira.Path.IssuesecurityschemesStep.Members {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        issueSecurityLevelId: [String]? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueSecurityLevelMemberPage {
        try await self.contract.issuesecurityschemes.members.list(
            schemeId: self.schemeId,
            AtlassianJiraContracts2.Issuesecurityschemes.Members.Request.ListQuery(startAt: startAt, maxResults: maxResults, issueSecurityLevelId: issueSecurityLevelId, expand: expand)
        )
    }
}
