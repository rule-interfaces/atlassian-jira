public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.IssuetypeStep {
    public struct Alternatives: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let issueTypeId: String
    }
}

extension Atlassian.Jira.Path.IssuetypeStep {
    public var alternatives: Atlassian.Jira.Path.IssuetypeStep.Alternatives { .init(contract: contract, issueTypeId: issueTypeId) }
}

extension Atlassian.Jira.Path.IssuetypeStep.Alternatives {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.IssueTypeDetails] { try await self.contract.issuetype.alternatives.list(issueTypeId: self.issueTypeId) }
}
