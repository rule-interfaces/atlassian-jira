public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path.FieldStep {
    public struct Option: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep {
    public var option: Atlassian.Jira.Path.FieldStep.Option { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Option {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOptionPage {
        try await self.contract.field.option.list(fieldId: self.fieldId, AtlassianJiraContracts1.Field.Option.Request.ListQuery(startAt: startAt, maxResults: maxResults))
    }

    public func create(
        value: String,
        config: Atlassian.Jira.IssueFieldOptionConfiguration? = nil,
        properties: JSON? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOption {
        try await self.contract.field.option.create(
            fieldId: self.fieldId,
            AtlassianJiraContracts1.Field.Option.Request.Create(value: value, config: config, properties: properties, additional: additional)
        )
    }
}
