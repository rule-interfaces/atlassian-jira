public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Coder
public import IETF_RFC_3986
public import JSON

extension Atlassian.Jira.Path.ProjectStep {
    public struct Avatar: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var avatar: Atlassian.Jira.Path.ProjectStep.Avatar { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Avatar {
    public func update(
        id: String,
        fileName: String? = nil,
        isDeletable: Bool? = nil,
        isSelected: Bool? = nil,
        isSystemAvatar: Bool? = nil,
        owner: String? = nil,
        urls: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.project.avatar.update(
            projectIdOrKey: self.projectIdOrKey,
            AtlassianJiraContracts3.Project.Avatar.Request.Update(
                id: id,
                fileName: fileName,
                isDeletable: isDeletable,
                isSelected: isSelected,
                isSystemAvatar: isSystemAvatar,
                owner: owner,
                urls: urls,
                additional: additional
            )
        )
    }
}
