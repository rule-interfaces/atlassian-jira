import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Permissions {
    public struct Check: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Permissions {
    public var check: Atlassian.Jira.Path.Permissions.Check { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Permissions.Check {
    public func callAsFunction(
        accountId: String? = nil,
        globalPermissions: [String]? = nil,
        projectPermissions: [Atlassian.Jira.BulkProjectPermissions]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkPermissionGrants {
        try await self.contract.permissions.check(
            AtlassianJiraContracts3.Permissions.Check.RequestValues.CallAsFunction(accountId: accountId, globalPermissions: globalPermissions, projectPermissions: projectPermissions)
        )
    }
}
