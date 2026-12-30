public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.VersionStep {
    public struct UnresolvedIssueCount: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let versionId: String
    }
}

extension Atlassian.Jira.Path.VersionStep {
    public var unresolvedIssueCount: Atlassian.Jira.Path.VersionStep.UnresolvedIssueCount { .init(contract: contract, versionId: versionId) }
}

extension Atlassian.Jira.Path.VersionStep.UnresolvedIssueCount {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionUnresolvedIssuesCount { try await self.contract.version.unresolvedIssueCount.get(versionId: self.versionId) }
}
