public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldconfigurationschemeStep.Mapping {
    public struct Delete: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.FieldconfigurationschemeStep.Mapping {
    public var delete: Atlassian.Jira.Path.FieldconfigurationschemeStep.Mapping.Delete { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FieldconfigurationschemeStep.Mapping.Delete {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(issueTypeIds: [String]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.fieldconfigurationscheme.mapping.delete(
            id: self.id,
            AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Delete.RequestValues.CallAsFunction(issueTypeIds: issueTypeIds)
        )
    }
}
