public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.FieldconfigurationStep {
    public struct Fields: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.FieldconfigurationStep {
    public var fields: Atlassian.Jira.Path.FieldconfigurationStep.Fields { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FieldconfigurationStep.Fields {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationItemPage {
        try await self.contract.fieldconfiguration.fields.list(id: self.id, AtlassianJiraContracts1.Fieldconfiguration.Fields.Request.ListQuery(startAt: startAt, maxResults: maxResults))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(fieldConfigurationItems: [Atlassian.Jira.FieldConfigurationItem]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.fieldconfiguration.fields.update(id: self.id, AtlassianJiraContracts1.Fieldconfiguration.Fields.Request.Update(fieldConfigurationItems: fieldConfigurationItems))
    }
}
