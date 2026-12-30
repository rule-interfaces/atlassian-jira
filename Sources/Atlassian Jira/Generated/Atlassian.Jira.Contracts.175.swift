public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ProjectStep {
    public struct FeaturesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
        package let featureKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public func features(_ featureKey: String) -> Atlassian.Jira.Path.ProjectStep.FeaturesStep { .init(contract: contract, projectIdOrKey: projectIdOrKey, featureKey: featureKey) }
}

extension Atlassian.Jira.Path.ProjectStep.FeaturesStep {
    public func update(state: AtlassianJiraContracts3.Project.Features.Request.Update.State? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContainerForProjectFeatures {
        try await self.contract.project.features.update(projectIdOrKey: self.projectIdOrKey, featureKey: self.featureKey, AtlassianJiraContracts3.Project.Features.Request.Update(state: state))
    }
}
