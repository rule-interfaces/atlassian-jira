public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct FieldconfigurationStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path {
    public func fieldconfiguration(_ id: Int64) -> Atlassian.Jira.Path.FieldconfigurationStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FieldconfigurationStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(name: String, description: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.fieldconfiguration.update(id: self.id, AtlassianJiraContracts1.Fieldconfiguration.Request.Update(name: name, description: description))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.fieldconfiguration.delete(id: self.id) }
}
