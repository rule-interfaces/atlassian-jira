public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep.ContextStep {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let contextId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep {
    public var project: Atlassian.Jira.Path.FieldStep.ContextStep.Project { .init(contract: contract, fieldId: fieldId, contextId: contextId) }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.Project {
    public func set(projectIds: [String]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.context.project.set(fieldId: self.fieldId, contextId: self.contextId, AtlassianJiraContracts1.Field.Context.Project.Request.Set(projectIds: projectIds))
    }
}
