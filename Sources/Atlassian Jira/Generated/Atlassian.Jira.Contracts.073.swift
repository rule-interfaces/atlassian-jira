public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.FieldStep.Option {
    public struct Suggestions: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep.Option {
    public var suggestions: Atlassian.Jira.Path.FieldStep.Option.Suggestions { .init(contract: contract, fieldId: fieldId) }
}
