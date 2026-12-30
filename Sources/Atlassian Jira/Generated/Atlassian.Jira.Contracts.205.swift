public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.VersionStep {
    public struct RelatedIssueCounts: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let versionId: String
    }
}

extension Atlassian.Jira.Path.VersionStep {
    public var relatedIssueCounts: Atlassian.Jira.Path.VersionStep.RelatedIssueCounts { .init(contract: contract, versionId: versionId) }
}

extension Atlassian.Jira.Path.VersionStep.RelatedIssueCounts {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionIssueCounts { try await self.contract.version.relatedIssueCounts.get(versionId: self.versionId) }
}
