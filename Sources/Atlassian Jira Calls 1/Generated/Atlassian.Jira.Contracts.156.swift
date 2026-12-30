import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Mypermissions: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var mypermissions: Atlassian.Jira.Path.Mypermissions { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Mypermissions {
    public func get(
        projectKey: String? = nil,
        projectId: String? = nil,
        issueKey: String? = nil,
        issueId: String? = nil,
        permissions: String? = nil,
        projectUuid: String? = nil,
        projectConfigurationUuid: String? = nil,
        commentId: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Permissions {
        try await self.contract.mypermissions.get(
            AtlassianJiraContracts3.Mypermissions.Request.GetQuery(
                projectKey: projectKey,
                projectId: projectId,
                issueKey: issueKey,
                issueId: issueId,
                permissions: permissions,
                projectUuid: projectUuid,
                projectConfigurationUuid: projectConfigurationUuid,
                commentId: commentId
            )
        )
    }
}
