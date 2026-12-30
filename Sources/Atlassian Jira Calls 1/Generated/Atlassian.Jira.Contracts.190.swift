import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Project {
    public struct Recent: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Project {
    public var recent: Atlassian.Jira.Path.Project.Recent { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Project.Recent {
    public func list(expand: String? = nil, properties: [[String: String]]? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Project] {
        try await self.contract.project.recent.list(AtlassianJiraContracts3.Project.Recent.Request.ListQuery(expand: expand, properties: properties))
    }
}
