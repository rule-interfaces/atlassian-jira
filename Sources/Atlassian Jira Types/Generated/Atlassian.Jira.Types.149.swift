public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTemplateRequest: Hashable, Sendable, JSON.Coded {
        @Named("boardFeatures")
        public var boardFeatures: Atlassian.Jira.BoardFeaturesPayload?
        public var boards: Atlassian.Jira.BoardsPayload?
        public var field: Atlassian.Jira.FieldCapabilityPayload?
        @Named("issueType")
        public var issueType: Atlassian.Jira.IssueTypeProjectCreatePayload?
        public var notification: Atlassian.Jira.NotificationSchemePayload?
        @Named("permissionScheme")
        public var permissionScheme: Atlassian.Jira.PermissionPayload?
        public var project: Atlassian.Jira.ProjectPayload?
        public var role: Atlassian.Jira.RolesCapabilityPayload?
        public var scope: Atlassian.Jira.ScopePayload?
        public var security: Atlassian.Jira.SecuritySchemePayload?
        public var workflow: Atlassian.Jira.WorkflowCapabilityPayload?

        @inline(never)
        public init(
            boardFeatures: Atlassian.Jira.BoardFeaturesPayload? = nil,
            boards: Atlassian.Jira.BoardsPayload? = nil,
            field: Atlassian.Jira.FieldCapabilityPayload? = nil,
            issueType: Atlassian.Jira.IssueTypeProjectCreatePayload? = nil,
            notification: Atlassian.Jira.NotificationSchemePayload? = nil,
            permissionScheme: Atlassian.Jira.PermissionPayload? = nil,
            project: Atlassian.Jira.ProjectPayload? = nil,
            role: Atlassian.Jira.RolesCapabilityPayload? = nil,
            scope: Atlassian.Jira.ScopePayload? = nil,
            security: Atlassian.Jira.SecuritySchemePayload? = nil,
            workflow: Atlassian.Jira.WorkflowCapabilityPayload? = nil
        ) {
            self.boardFeatures = boardFeatures
            self.boards = boards
            self.field = field
            self.issueType = issueType
            self.notification = notification
            self.permissionScheme = permissionScheme
            self.project = project
            self.role = role
            self.scope = scope
            self.security = security
            self.workflow = workflow
        }
    }
}
