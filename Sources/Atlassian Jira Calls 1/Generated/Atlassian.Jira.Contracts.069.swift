import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.DataPolicy {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.DataPolicy {
    public var project: Atlassian.Jira.Path.DataPolicy.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.DataPolicy.Project {
    public func list(ids: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectDataPolicies {
        try await self.contract.dataPolicy.project.list(AtlassianJiraContracts1.DataPolicy.Project.Request.ListQuery(ids: ids))
    }
}
