public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssueStep {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueIdOrKey: String
    }
}

extension Atlassian.Jira.Path.IssueStep {
    public var properties: Atlassian.Jira.Path.IssueStep.Properties { .init(contract: contract, issueIdOrKey: issueIdOrKey) }
}

extension Atlassian.Jira.Path.IssueStep.Properties {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys { try await self.contract.issue.properties.list(issueIdOrKey: self.issueIdOrKey) }
}
