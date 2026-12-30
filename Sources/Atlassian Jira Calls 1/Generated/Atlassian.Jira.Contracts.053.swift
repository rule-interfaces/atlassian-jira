import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Config {
    public struct FieldschemesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.Config {
    public func fieldschemes(_ id: Int64) -> Atlassian.Jira.Path.Config.FieldschemesStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.Config.FieldschemesStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetFieldAssociationSchemeByIdResponse { try await self.contract.config.fieldschemes.get(id: self.id) }

    public func update(description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UpdateFieldAssociationSchemeResponse {
        try await self.contract.config.fieldschemes.update(id: self.id, AtlassianJiraContracts1.Config.Fieldschemes.Request.Update(description: description, name: name))
    }

    public func delete() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DeleteFieldAssociationSchemeResponse { try await self.contract.config.fieldschemes.delete(id: self.id) }

    public func clone(name: String, description: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreateFieldAssociationSchemeResponse {
        try await self.contract.config.fieldschemes.clone(id: self.id, AtlassianJiraContracts1.Config.Fieldschemes.Request.Clone(name: name, description: description))
    }
}
