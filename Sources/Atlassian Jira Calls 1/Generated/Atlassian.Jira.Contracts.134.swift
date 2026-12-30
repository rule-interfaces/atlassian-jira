import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issuetype {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuetype {
    public var project: Atlassian.Jira.Path.Issuetype.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuetype.Project {
    public func list(projectId: Int64, level: Int32? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.IssueTypeDetails] {
        try await self.contract.issuetype.project.list(AtlassianJiraContracts2.Issuetype.Project.Request.ListQuery(projectId: projectId, level: level))
    }
}
