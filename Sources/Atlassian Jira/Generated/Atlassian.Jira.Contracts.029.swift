public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Fields {
    public struct Task: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let connectKey: String
        package let jiraIssueFieldsKey: String
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Fields {
    public var task: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Fields.Task { .init(contract: contract, connectKey: connectKey, jiraIssueFieldsKey: jiraIssueFieldsKey) }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Fields.Task {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgress {
        try await self.contract.rest.atlassianConnect.v1.migration.task.get(connectKey: self.connectKey, jiraIssueFieldsKey: self.jiraIssueFieldsKey)
    }

    public func create(retriggerCompletedMigration: Bool? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.rest.atlassianConnect.v1.migration.task.create(
            connectKey: self.connectKey,
            jiraIssueFieldsKey: self.jiraIssueFieldsKey,
            AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Request.CreateQuery(retriggerCompletedMigration: retriggerCompletedMigration)
        )
    }
}
