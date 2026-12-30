public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.VersionStep {
    public struct RelatedworkStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let versionId: String
        package let relatedWorkId: String
    }
}

extension Atlassian.Jira.Path.VersionStep {
    public func relatedwork(_ relatedWorkId: String) -> Atlassian.Jira.Path.VersionStep.RelatedworkStep { .init(contract: contract, versionId: versionId, relatedWorkId: relatedWorkId) }
}

extension Atlassian.Jira.Path.VersionStep.RelatedworkStep {
    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.version.relatedwork.delete(versionId: self.versionId, relatedWorkId: self.relatedWorkId) }
}
