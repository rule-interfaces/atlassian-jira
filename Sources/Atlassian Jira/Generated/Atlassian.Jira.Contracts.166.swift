public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Version: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var version: Atlassian.Jira.Path.ProjectStep.Version { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Version {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        orderBy: String? = nil,
        query: String? = nil,
        status: String? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionPage {
        try await self.contract.project.version.list(
            projectIdOrKey: self.projectIdOrKey,
            AtlassianJiraContracts3.Project.Version.Request.ListQuery(startAt: startAt, maxResults: maxResults, orderBy: orderBy, query: query, status: status, expand: expand)
        )
    }
}
