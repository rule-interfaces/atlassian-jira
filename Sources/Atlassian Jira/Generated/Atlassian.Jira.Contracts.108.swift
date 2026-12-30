public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssueStep {
    public struct Editmeta: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var editmeta: Atlassian.Jira.Path.IssueStep.Editmeta { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Editmeta {
    public func get(overrideScreenSecurity: Bool? = nil, overrideEditableFlag: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueUpdateMetadata {
        try await self.contract.issue.editmeta.get(
            issueIdOrKey: self.issueIdOrKey,
            AtlassianJiraContracts2.Issue.Editmeta.Request.GetQuery(overrideScreenSecurity: overrideScreenSecurity, overrideEditableFlag: overrideEditableFlag)
        )
    }
}
