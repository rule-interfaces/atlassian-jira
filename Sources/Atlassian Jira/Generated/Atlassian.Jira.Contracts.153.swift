public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply

extension Atlassian.Jira.Path {
    public struct ProjectStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path {
    public func project(_ projectIdOrKey: String) -> Atlassian.Jira.Path.ProjectStep { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep {
    public func get(expand: String? = nil, properties: [String]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Project {
        try await self.contract.project.get(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Project.Request.GetQuery(expand: expand, properties: properties))
    }

    public func update(
        expand: String? = nil,
        assigneeType: AtlassianJiraContracts3.Project.Request.Update.AssigneeType? = nil,
        avatarId: Int64? = nil,
        categoryId: Int64? = nil,
        description: String? = nil,
        issueSecurityScheme: Int64? = nil,
        key: String? = nil,
        lead: String? = nil,
        leadAccountId: String? = nil,
        name: String? = nil,
        notificationScheme: Int64? = nil,
        permissionScheme: Int64? = nil,
        releasedProjectKeys: [String]? = nil,
        url: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Project {
        try await self.contract.project.update(
            projectIdOrKey: self.projectIdOrKey,
            AtlassianJiraContracts3.Project.Request.UpdateQuery(expand: expand),
            AtlassianJiraContracts3.Project.Request.Update(
                assigneeType: assigneeType,
                avatarId: avatarId,
                categoryId: categoryId,
                description: description,
                issueSecurityScheme: issueSecurityScheme,
                key: key,
                lead: lead,
                leadAccountId: leadAccountId,
                name: name,
                notificationScheme: notificationScheme,
                permissionScheme: permissionScheme,
                releasedProjectKeys: releasedProjectKeys,
                url: url
            )
        )
    }

    public func delete(enableUndo: Bool? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.project.delete(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Project.Request.DeleteProjectIdOrKeyQuery2(enableUndo: enableUndo))
    }

    public func archive() async throws(Atlassian.Jira.Failure) { try await self.contract.project.archive(projectIdOrKey: self.projectIdOrKey) }

    public func loadAvatar(_ query: AtlassianJiraContracts3.Project.Request.LoadAvatarQuery, _ request: HTTP.Body.Media) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Avatar {
        try await self.contract.project.loadAvatar(projectIdOrKey: self.projectIdOrKey, query, request)
    }

    public func delete() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny? { try await self.contract.project.delete(projectIdOrKey: self.projectIdOrKey).body }

    public func restore() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Project { try await self.contract.project.restore(projectIdOrKey: self.projectIdOrKey) }

    public func deleteReply() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?> {
        try await self.contract.project.delete(projectIdOrKey: self.projectIdOrKey)
    }
}
