public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FilterStep {
    public struct Permission: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.FilterStep {
    public var permission: Atlassian.Jira.Path.FilterStep.Permission { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FilterStep.Permission {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.SharePermission] { try await self.contract.filter.permission.list(id: self.id) }

    public func add(
        type: AtlassianJiraContracts2.Filter.Permission.Request.Add.TypeValue,
        accountId: String? = nil,
        groupId: String? = nil,
        groupname: String? = nil,
        projectId: String? = nil,
        projectRoleId: String? = nil,
        rights: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.SharePermission] {
        try await self.contract.filter.permission.add(
            id: self.id,
            AtlassianJiraContracts2.Filter.Permission.Request.Add(
                type: type,
                accountId: accountId,
                groupId: groupId,
                groupname: groupname,
                projectId: projectId,
                projectRoleId: projectRoleId,
                rights: rights
            )
        )
    }
}
