public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.FieldStep.Association {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep.Association {
    public var project: Atlassian.Jira.Path.FieldStep.Association.Project { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Association.Project {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldProjectAssociationPage {
        try await self.contract.field.association.project.list(fieldId: self.fieldId, AtlassianJiraContracts1.Field.Association.Project.Request.ListQuery(startAt: startAt, maxResults: maxResults))
    }
}
