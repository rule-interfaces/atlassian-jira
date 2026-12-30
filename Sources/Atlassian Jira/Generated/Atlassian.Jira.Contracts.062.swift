public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.FieldStep {
    public struct Association: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep {
    public var association: Atlassian.Jira.Path.FieldStep.Association { .init(contract: contract, fieldId: fieldId) }
}
