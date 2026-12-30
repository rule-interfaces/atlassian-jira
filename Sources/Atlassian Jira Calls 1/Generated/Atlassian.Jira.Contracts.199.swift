import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectTemplate {
    public struct RemoveTemplate: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.ProjectTemplate {
    public var removeTemplate: Atlassian.Jira.Path.ProjectTemplate.RemoveTemplate { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ProjectTemplate.RemoveTemplate {
    public func callAsFunction(templateKey: String) async throws(Atlassian.Jira.Failure) {
        try await self.contract.projectTemplate.removeTemplate(AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate.RequestValues.CallAsFunctionQuery(templateKey: templateKey))
    }
}
