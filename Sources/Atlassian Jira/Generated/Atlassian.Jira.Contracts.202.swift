public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct VersionStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let versionId: String
    }
}

extension Atlassian.Jira.Path {
    public func version(_ versionId: String) -> Atlassian.Jira.Path.VersionStep { .init(contract: contract, versionId: versionId) }
}

extension Atlassian.Jira.Path.VersionStep {
    public func get(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Version {
        try await self.contract.version.get(versionId: self.versionId, AtlassianJiraContracts4.Version.Request.GetQuery(expand: expand))
    }

    public func update(
        approvers: [Atlassian.Jira.VersionApprover]? = nil,
        archived: Bool? = nil,
        description: String? = nil,
        driver: String? = nil,
        expand: String? = nil,
        id: String? = nil,
        issuesStatusForFixVersion: Atlassian.Jira.VersionIssuesStatus? = nil,
        moveUnfixedIssuesTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        name: String? = nil,
        operations: [Atlassian.Jira.SimpleLink]? = nil,
        overdue: Bool? = nil,
        project: String? = nil,
        projectId: Int64? = nil,
        releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        released: Bool? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        userReleaseDate: String? = nil,
        userStartDate: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Version {
        try await self.contract.version.update(
            versionId: self.versionId,
            AtlassianJiraContracts4.Version.Request.Update(
                approvers: approvers,
                archived: archived,
                description: description,
                driver: driver,
                expand: expand,
                id: id,
                issuesStatusForFixVersion: issuesStatusForFixVersion,
                moveUnfixedIssuesTo: moveUnfixedIssuesTo,
                name: name,
                operations: operations,
                overdue: overdue,
                project: project,
                projectId: projectId,
                releaseDate: releaseDate,
                released: released,
                self: _self,
                startDate: startDate,
                userReleaseDate: userReleaseDate,
                userStartDate: userStartDate
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(moveFixIssuesTo: String? = nil, moveAffectedIssuesTo: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.version.delete(
            versionId: self.versionId,
            AtlassianJiraContracts4.Version.Request.DeleteQuery(moveFixIssuesTo: moveFixIssuesTo, moveAffectedIssuesTo: moveAffectedIssuesTo)
        )
    }

    public func move(
        after: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        position: AtlassianJiraContracts4.Version.Request.Move.Position? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Version {
        try await self.contract.version.move(versionId: self.versionId, AtlassianJiraContracts4.Version.Request.Move(after: after, position: position))
    }

    public func removeAndSwap(
        customFieldReplacementList: [Atlassian.Jira.CustomFieldReplacement]? = nil,
        moveAffectedIssuesTo: Int64? = nil,
        moveFixIssuesTo: Int64? = nil
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.version.removeAndSwap(
            versionId: self.versionId,
            AtlassianJiraContracts4.Version.Request.RemoveAndSwap(customFieldReplacementList: customFieldReplacementList, moveAffectedIssuesTo: moveAffectedIssuesTo, moveFixIssuesTo: moveFixIssuesTo)
        )
    }
}
