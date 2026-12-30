public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.ProjectStep {
    public struct ClassificationLevel: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var classificationLevel: Atlassian.Jira.Path.ProjectStep.ClassificationLevel { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}
