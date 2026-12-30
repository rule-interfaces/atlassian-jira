public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path.ProjectStep.ClassificationLevel {
    public struct Default: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep.ClassificationLevel {
    public var `default`: Atlassian.Jira.Path.ProjectStep.ClassificationLevel.Default { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.ClassificationLevel.Default {
    public func get() async throws(Atlassian.Jira.Failure) -> JSON { try await self.contract.project.classificationLevel.`default`.get(projectIdOrKey: self.projectIdOrKey) }

    public func update(id: String) async throws(Atlassian.Jira.Failure) {
        try await self.contract.project.classificationLevel.`default`.update(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Project.ClassificationLevel.Default.Request.Update(id: id))
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.project.classificationLevel.`default`.delete(projectIdOrKey: self.projectIdOrKey) }
}
