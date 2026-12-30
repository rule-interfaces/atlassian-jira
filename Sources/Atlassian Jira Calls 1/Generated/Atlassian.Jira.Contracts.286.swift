import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Workflows.Create {
    public struct Validation: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflows.Create {
    public var validation: Atlassian.Jira.Path.Workflows.Create.Validation { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows.Create.Validation {
    public func callAsFunction(
        payload: Atlassian.Jira.WorkflowCreateRequest,
        validationOptions: Atlassian.Jira.ValidationOptionsForCreate? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowValidationErrorList {
        try await self.contract.workflows.create.validation(AtlassianJiraContracts4.Workflows.Create.Validation.RequestValues.CallAsFunction(payload: payload, validationOptions: validationOptions))
    }
}
