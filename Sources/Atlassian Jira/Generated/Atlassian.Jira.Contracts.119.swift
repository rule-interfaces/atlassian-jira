public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssueStep.WorklogStep {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
        package let worklogId: String
    }
}

extension Atlassian.Jira.Path.IssueStep.WorklogStep {
    public var properties: Atlassian.Jira.Path.IssueStep.WorklogStep.Properties { .init(contract: contract, issueIdOrKey: issueIdOrKey, worklogId: worklogId) }
}

extension Atlassian.Jira.Path.IssueStep.WorklogStep.Properties {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys {
        try await self.contract.issue.worklog.properties.list(issueIdOrKey: self.issueIdOrKey, worklogId: self.worklogId)
    }
}
