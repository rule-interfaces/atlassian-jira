public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep {
    public struct Screens: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep {
    public var screens: Atlassian.Jira.Path.FieldStep.Screens { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Screens {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenWithTabPage {
        try await self.contract.field.screens.list(fieldId: self.fieldId, AtlassianJiraContracts1.Field.Screens.Request.ListQuery(startAt: startAt, maxResults: maxResults, expand: expand))
    }
}
