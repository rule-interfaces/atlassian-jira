public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.VersionStep {
    public struct MergetoStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let versionId: String
        package let moveIssuesTo: String
    }
}

extension Atlassian.Jira.Path.VersionStep {
    public func mergeto(_ moveIssuesTo: String) -> Atlassian.Jira.Path.VersionStep.MergetoStep { .init(contract: contract, versionId: versionId, moveIssuesTo: moveIssuesTo) }
}

extension Atlassian.Jira.Path.VersionStep.MergetoStep {
    public func merge() async throws(Atlassian.Jira.Failure) { try await self.contract.version.mergeto.merge(versionId: self.versionId, moveIssuesTo: self.moveIssuesTo) }
}
