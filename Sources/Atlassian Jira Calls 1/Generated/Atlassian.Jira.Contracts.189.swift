public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var project: Atlassian.Jira.Path.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Project {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(expand: String? = nil, recent: Int32? = nil, properties: [String]? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Project] {
        try await self.contract.project.list(AtlassianJiraContracts3.Project.Request.ListQuery(expand: expand, recent: recent, properties: properties))
    }

    public func create(
        key: String,
        name: String,
        assigneeType: AtlassianJiraContracts3.Project.Request.Create.AssigneeType? = nil,
        avatarId: Int64? = nil,
        categoryId: Int64? = nil,
        description: String? = nil,
        fieldConfigurationScheme: Int64? = nil,
        fieldScheme: Int64? = nil,
        issueSecurityScheme: Int64? = nil,
        issueTypeScheme: Int64? = nil,
        issueTypeScreenScheme: Int64? = nil,
        lead: String? = nil,
        leadAccountId: String? = nil,
        notificationScheme: Int64? = nil,
        permissionScheme: Int64? = nil,
        projectTemplateKey: AtlassianJiraContracts3.Project.Request.Create.ProjectTemplateKey? = nil,
        projectTypeKey: AtlassianJiraContracts3.Project.Request.Create.ProjectTypeKey? = nil,
        url: String? = nil,
        workflowScheme: Int64? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectIdentifiers {
        try await self.contract.project.create(
            AtlassianJiraContracts3.Project.Request.Create(
                key: key,
                name: name,
                assigneeType: assigneeType,
                avatarId: avatarId,
                categoryId: categoryId,
                description: description,
                fieldConfigurationScheme: fieldConfigurationScheme,
                fieldScheme: fieldScheme,
                issueSecurityScheme: issueSecurityScheme,
                issueTypeScheme: issueTypeScheme,
                issueTypeScreenScheme: issueTypeScreenScheme,
                lead: lead,
                leadAccountId: leadAccountId,
                notificationScheme: notificationScheme,
                permissionScheme: permissionScheme,
                projectTemplateKey: projectTemplateKey,
                projectTypeKey: projectTypeKey,
                url: url,
                workflowScheme: workflowScheme
            )
        )
    }
}
