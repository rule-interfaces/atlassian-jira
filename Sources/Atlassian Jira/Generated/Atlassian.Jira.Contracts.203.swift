public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path.VersionStep {
    public struct Relatedwork: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let versionId: String
    }
}

extension Atlassian.Jira.Path.VersionStep {
    public var relatedwork: Atlassian.Jira.Path.VersionStep.Relatedwork { .init(contract: contract, versionId: versionId) }
}

extension Atlassian.Jira.Path.VersionStep.Relatedwork {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.VersionRelatedWork] { try await self.contract.version.relatedwork.list(versionId: self.versionId) }

    public func create(
        category: String,
        issueId: Int64? = nil,
        relatedWorkId: String? = nil,
        title: String? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionRelatedWork {
        try await self.contract.version.relatedwork.create(
            versionId: self.versionId,
            AtlassianJiraContracts4.Version.Relatedwork.Request.Create(category: category, issueId: issueId, relatedWorkId: relatedWorkId, title: title, url: url)
        )
    }

    public func update(
        category: String,
        issueId: Int64? = nil,
        relatedWorkId: String? = nil,
        title: String? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionRelatedWork {
        try await self.contract.version.relatedwork.update(
            versionId: self.versionId,
            AtlassianJiraContracts4.Version.Relatedwork.Request.Update(category: category, issueId: issueId, relatedWorkId: relatedWorkId, title: title, url: url)
        )
    }
}
