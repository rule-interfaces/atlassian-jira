import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Workflows.Update {
    public struct Validation: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflows.Update {
    public var validation: Atlassian.Jira.Path.Workflows.Update.Validation { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows.Update.Validation {
    public func callAsFunction(
        payload: Atlassian.Jira.WorkflowUpdateRequest,
        validationOptions: Atlassian.Jira.ValidationOptionsForUpdate? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowValidationErrorList {
        try await self.contract.workflows.update.validation(AtlassianJiraContracts4.Workflows.Update.Validation.RequestValues.CallAsFunction(payload: payload, validationOptions: validationOptions))
    }
}
