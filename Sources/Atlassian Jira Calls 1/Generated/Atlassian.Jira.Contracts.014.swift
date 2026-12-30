import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.App.Field.Context.Configuration {
    public struct List: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.App.Field.Context.Configuration {
    public var list: Atlassian.Jira.Path.App.Field.Context.Configuration.List { .init(contract: contract) }
}

extension Atlassian.Jira.Path.App.Field.Context.Configuration.List {
    public func callAsFunction(
        fieldIdsOrKeys: [String],
        id: [Int64]? = nil,
        fieldContextId: [Int64]? = nil,
        issueId: Int64? = nil,
        projectKeyOrId: String? = nil,
        issueTypeId: String? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkContextualConfigurationPage {
        try await self.contract.app.field.context.configuration.list(
            AtlassianJiraContracts1.App.Field.Context.Configuration.List.RequestValues.CallAsFunctionQuery(
                id: id,
                fieldContextId: fieldContextId,
                issueId: issueId,
                projectKeyOrId: projectKeyOrId,
                issueTypeId: issueTypeId,
                startAt: startAt,
                maxResults: maxResults
            ),
            AtlassianJiraContracts1.App.Field.Context.Configuration.List.RequestValues.CallAsFunction(fieldIdsOrKeys: fieldIdsOrKeys)
        )
    }
}
