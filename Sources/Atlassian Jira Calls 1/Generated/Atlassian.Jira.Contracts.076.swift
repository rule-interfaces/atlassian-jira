import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Field {
    public struct Association: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Field {
    public var association: Atlassian.Jira.Path.Field.Association { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Field.Association {
    public func update(associationContexts: [Atlassian.Jira.AssociationContextObject], fields: [Atlassian.Jira.FieldIdentifierObject]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.association.update(AtlassianJiraContracts1.Field.Association.Request.Update(associationContexts: associationContexts, fields: fields))
    }

    public func delete(associationContexts: [Atlassian.Jira.AssociationContextObject], fields: [Atlassian.Jira.FieldIdentifierObject]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.association.delete(AtlassianJiraContracts1.Field.Association.Request.Delete(associationContexts: associationContexts, fields: fields))
    }
}
