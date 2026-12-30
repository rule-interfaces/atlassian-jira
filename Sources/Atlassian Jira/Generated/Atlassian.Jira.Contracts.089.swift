public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct FieldconfigurationschemeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path {
    public func fieldconfigurationscheme(_ id: Int64) -> Atlassian.Jira.Path.FieldconfigurationschemeStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FieldconfigurationschemeStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(name: String, description: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.fieldconfigurationscheme.update(id: self.id, AtlassianJiraContracts1.Fieldconfigurationscheme.Request.Update(name: name, description: description))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.fieldconfigurationscheme.delete(id: self.id) }
}
