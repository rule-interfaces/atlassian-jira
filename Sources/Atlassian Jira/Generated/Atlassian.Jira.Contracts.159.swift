public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Component: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var component: Atlassian.Jira.Path.ProjectStep.Component { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Component {
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        orderBy: String? = nil,
        componentSource: AtlassianJiraContracts3.Project.Component.Request.ListQuery.ComponentSource? = nil,
        query: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ComponentWithIssueCountPage {
        try await self.contract.project.component.list(
            projectIdOrKey: self.projectIdOrKey,
            AtlassianJiraContracts3.Project.Component.Request.ListQuery(startAt: startAt, maxResults: maxResults, orderBy: orderBy, componentSource: componentSource, query: query)
        )
    }
}
