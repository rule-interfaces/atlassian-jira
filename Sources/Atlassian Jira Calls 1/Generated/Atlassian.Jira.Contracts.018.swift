import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.App.FieldStep.Context {
    public struct Configuration: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldIdOrKey: String
    }
}

extension Atlassian.Jira.Path.App.FieldStep.Context {
    public var configuration: Atlassian.Jira.Path.App.FieldStep.Context.Configuration { .init(contract: contract, fieldIdOrKey: fieldIdOrKey) }
}

extension Atlassian.Jira.Path.App.FieldStep.Context.Configuration {
    public func list(
        id: [Int64]? = nil,
        fieldContextId: [Int64]? = nil,
        issueId: Int64? = nil,
        projectKeyOrId: String? = nil,
        issueTypeId: String? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContextualConfigurationPage {
        try await self.contract.app.field.context.configuration.listFieldIdOrKey(
            fieldIdOrKey: self.fieldIdOrKey,
            AtlassianJiraContracts1.App.Field.Context.Configuration.Request.ListFieldIdOrKeyQuery(
                id: id,
                fieldContextId: fieldContextId,
                issueId: issueId,
                projectKeyOrId: projectKeyOrId,
                issueTypeId: issueTypeId,
                startAt: startAt,
                maxResults: maxResults
            )
        )
    }

    public func update(configurations: [Atlassian.Jira.ContextualConfiguration]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.app.field.context.configuration.update(
            fieldIdOrKey: self.fieldIdOrKey,
            AtlassianJiraContracts1.App.Field.Context.Configuration.Request.Update(configurations: configurations)
        )
    }
}
