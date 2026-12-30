import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct Version: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var version: Atlassian.Jira.Path.Version { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Version {
    public func create(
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
        try await self.contract.version.create(
            AtlassianJiraContracts4.Version.Request.Create(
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
}
