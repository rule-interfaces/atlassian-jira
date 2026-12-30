public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.App.FieldStep {
    public struct Context: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldIdOrKey: String
    }
}

extension Atlassian.Jira.Path.App.FieldStep {
    public var context: Atlassian.Jira.Path.App.FieldStep.Context { .init(contract: contract, fieldIdOrKey: fieldIdOrKey) }
}
