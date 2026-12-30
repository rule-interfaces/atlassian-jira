import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Config.FieldschemesStep.FieldsStep {
    public struct Parameters: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.Config.FieldschemesStep.FieldsStep {
    public var parameters: Atlassian.Jira.Path.Config.FieldschemesStep.FieldsStep.Parameters { .init(contract: contract, id: id, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.Config.FieldschemesStep.FieldsStep.Parameters {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetFieldAssociationParametersResponse {
        try await self.contract.config.fieldschemes.fields.parameters.get(id: self.id, fieldId: self.fieldId)
    }
}
