public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ProjectStep {
    public struct Email: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var email: Atlassian.Jira.Path.ProjectStep.Email { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Email {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectEmailAddress { try await self.contract.project.email.get(projectIdOrKey: self.projectIdOrKey) }

    public func update(emailAddress: String? = nil, emailAddressStatus: [String]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.project.email.update(
            projectIdOrKey: self.projectIdOrKey,
            AtlassianJiraContracts3.Project.Email.Request.Update(emailAddress: emailAddress, emailAddressStatus: emailAddressStatus)
        )
    }
}
