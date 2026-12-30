public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.FieldconfigurationschemeStep {
    public struct Mapping: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.FieldconfigurationschemeStep {
    public var mapping: Atlassian.Jira.Path.FieldconfigurationschemeStep.Mapping { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FieldconfigurationschemeStep.Mapping {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func set(mappings: [Atlassian.Jira.FieldConfigurationToIssueTypeMapping]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.fieldconfigurationscheme.mapping.set(id: self.id, AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Request.Set(mappings: mappings))
    }
}
