public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct ClassificationLevels: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var classificationLevels: Atlassian.Jira.Path.ClassificationLevels { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ClassificationLevels {
    public func list(
        status: [AtlassianJiraContracts1.ClassificationLevels.Request.ListQuery.Status]? = nil,
        orderBy: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DataClassificationLevels {
        try await self.contract.classificationLevels.list(AtlassianJiraContracts1.ClassificationLevels.Request.ListQuery(status: status, orderBy: orderBy))
    }
}
