public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Permissionscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var permissionscheme: Atlassian.Jira.Path.Permissionscheme { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Permissionscheme {
    public func list(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionSchemes {
        try await self.contract.permissionscheme.list(AtlassianJiraContracts3.Permissionscheme.Request.ListQuery(expand: expand))
    }

    public func create(
        _ query: AtlassianJiraContracts3.Permissionscheme.Request.CreateQuery,
        _ request: AtlassianJiraContracts3.Permissionscheme.Request.Create
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PermissionScheme {
        try await self.contract.permissionscheme.create(query, request)
    }
}
