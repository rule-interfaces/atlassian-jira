public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Config.FieldschemesStep {
    public struct FieldsStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.Config.FieldschemesStep {
    public func fields(_ fieldId: String) -> Atlassian.Jira.Path.Config.FieldschemesStep.FieldsStep { .init(contract: contract, id: id, fieldId: fieldId) }
}
