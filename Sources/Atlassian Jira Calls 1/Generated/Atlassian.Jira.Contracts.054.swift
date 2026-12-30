import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Config.FieldschemesStep {
    public struct Fields: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.Config.FieldschemesStep {
    public var fields: Atlassian.Jira.Path.Config.FieldschemesStep.Fields { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.Config.FieldschemesStep.Fields {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, fieldId: [String]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldAssociationSchemeFieldSearchResultPage {
        try await self.contract.config.fieldschemes.fields.list(
            id: self.id,
            AtlassianJiraContracts1.Config.Fieldschemes.Fields.Request.ListQuery(startAt: startAt, maxResults: maxResults, fieldId: fieldId)
        )
    }
}
