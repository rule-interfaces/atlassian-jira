public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            var recent: AtlassianJiraContracts3.Project.Recent { get }
            var search: AtlassianJiraContracts3.Project.Search { get }
            var typeValue: AtlassianJiraContracts3.Project.TypeValue { get }
            var avatar: AtlassianJiraContracts3.Project.Avatar { get }
            var avatars: AtlassianJiraContracts3.Project.Avatars { get }
            var classificationConfig: AtlassianJiraContracts3.Project.ClassificationConfig { get }
            var classificationLevel: AtlassianJiraContracts3.Project.ClassificationLevel { get }
            var component: AtlassianJiraContracts3.Project.Component { get }
            var components: AtlassianJiraContracts3.Project.Components { get }
            var features: AtlassianJiraContracts3.Project.Features { get }
            var properties: AtlassianJiraContracts3.Project.Properties { get }
            var role: AtlassianJiraContracts3.Project.Role { get }
            var roledetails: AtlassianJiraContracts3.Project.Roledetails { get }
            var statuses: AtlassianJiraContracts3.Project.Statuses { get }
            var version: AtlassianJiraContracts3.Project.Version { get }
            var versions: AtlassianJiraContracts3.Project.Versions { get }
            var email: AtlassianJiraContracts3.Project.Email { get }
            var hierarchy: AtlassianJiraContracts3.Project.Hierarchy { get }
            var issuesecuritylevelscheme: AtlassianJiraContracts3.Project.Issuesecuritylevelscheme { get }
            var notificationscheme: AtlassianJiraContracts3.Project.Notificationscheme { get }
            var permissionscheme: AtlassianJiraContracts3.Project.Permissionscheme { get }
            var securitylevel: AtlassianJiraContracts3.Project.Securitylevel { get }
            func list(_ query: AtlassianJiraContracts3.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Project]
            func create(_ request: AtlassianJiraContracts3.Project.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectIdentifiers
            func get(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Project.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Project
            func update(
                projectIdOrKey: String,
                _ query: AtlassianJiraContracts3.Project.Request.UpdateQuery,
                _ request: AtlassianJiraContracts3.Project.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Project
            func delete(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Project.Request.DeleteProjectIdOrKeyQuery2) async throws(Atlassian.Jira.Failure)
            func archive(projectIdOrKey: String) async throws(Atlassian.Jira.Failure)
            func loadAvatar(
                projectIdOrKey: String,
                _ query: AtlassianJiraContracts3.Project.Request.LoadAvatarQuery,
                _ request: HTTP.Body.Media
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Avatar
            func delete(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?>
            func restore(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Project
        }
    }
}

extension AtlassianJiraContracts3.Project: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/project"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/project"
        HTTP.Body.json(AtlassianJiraContracts3.Project.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Project.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/recent", "rest/api/3/project/search", "rest/api/3/project/type")
        "rest/api/3/project"
        \.projectIdOrKey
        HTTP.Query.form(AtlassianJiraContracts3.Project.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/project"
        \.projectIdOrKey
        HTTP.Query.form(AtlassianJiraContracts3.Project.Request.UpdateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts3.Project.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Project.DeleteProjectIdOrKeyQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/project"
        \.projectIdOrKey
        HTTP.Query.form(AtlassianJiraContracts3.Project.Request.DeleteProjectIdOrKeyQuery2.self)
    }
}

extension AtlassianJiraContracts3.Project.Archive: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/project"
        \.projectIdOrKey
        "archive"
    }
}

extension AtlassianJiraContracts3.Project.LoadAvatar: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/project"
        \.projectIdOrKey
        "avatar2"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Request.LoadAvatarQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension AtlassianJiraContracts3.Project.DeleteProjectIdOrKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/project"
        \.projectIdOrKey
        "delete"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Atlassian.Jira.TaskProgressOfAny.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder)), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts3.Project.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/project"
        \.projectIdOrKey
        "restore"
    }
}

extension AtlassianJiraContracts3.Project {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        public var recent: Int32?
        public var properties: [String]?

        public init(expand: String? = nil, recent: Int32? = nil, properties: [String]? = nil) {
            self.expand = expand
            self.recent = recent
            self.properties = properties
        }
    }
}

extension AtlassianJiraContracts3.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        @Named("assigneeType")
        public var assigneeType: AtlassianJiraContracts3.Project.Request.Create.AssigneeType?
        @Named("avatarId")
        public var avatarId: Int64?
        @Named("categoryId")
        public var categoryId: Int64?
        public var description: String?
        @Named("fieldConfigurationScheme")
        public var fieldConfigurationScheme: Int64?
        @Named("fieldScheme")
        public var fieldScheme: Int64?
        @Named("issueSecurityScheme")
        public var issueSecurityScheme: Int64?
        @Named("issueTypeScheme")
        public var issueTypeScheme: Int64?
        @Named("issueTypeScreenScheme")
        public var issueTypeScreenScheme: Int64?
        public var lead: String?
        @Named("leadAccountId")
        public var leadAccountId: String?
        @Named("notificationScheme")
        public var notificationScheme: Int64?
        @Named("permissionScheme")
        public var permissionScheme: Int64?
        @Named("projectTemplateKey")
        public var projectTemplateKey: AtlassianJiraContracts3.Project.Request.Create.ProjectTemplateKey?
        @Named("projectTypeKey")
        public var projectTypeKey: AtlassianJiraContracts3.Project.Request.Create.ProjectTypeKey?
        public var url: String?
        @Named("workflowScheme")
        public var workflowScheme: Int64?

        public init(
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
        ) {
            self.key = key
            self.name = name
            self.assigneeType = assigneeType
            self.avatarId = avatarId
            self.categoryId = categoryId
            self.description = description
            self.fieldConfigurationScheme = fieldConfigurationScheme
            self.fieldScheme = fieldScheme
            self.issueSecurityScheme = issueSecurityScheme
            self.issueTypeScheme = issueTypeScheme
            self.issueTypeScreenScheme = issueTypeScreenScheme
            self.lead = lead
            self.leadAccountId = leadAccountId
            self.notificationScheme = notificationScheme
            self.permissionScheme = permissionScheme
            self.projectTemplateKey = projectTemplateKey
            self.projectTypeKey = projectTypeKey
            self.url = url
            self.workflowScheme = workflowScheme
        }
    }
}

extension AtlassianJiraContracts3.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        public var properties: [String]?

        public init(expand: String? = nil, properties: [String]? = nil) {
            self.expand = expand
            self.properties = properties
        }
    }
}

extension AtlassianJiraContracts3.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("assigneeType")
        public var assigneeType: AtlassianJiraContracts3.Project.Request.Update.AssigneeType?
        @Named("avatarId")
        public var avatarId: Int64?
        @Named("categoryId")
        public var categoryId: Int64?
        public var description: String?
        @Named("issueSecurityScheme")
        public var issueSecurityScheme: Int64?
        public var key: String?
        public var lead: String?
        @Named("leadAccountId")
        public var leadAccountId: String?
        public var name: String?
        @Named("notificationScheme")
        public var notificationScheme: Int64?
        @Named("permissionScheme")
        public var permissionScheme: Int64?
        @Named("releasedProjectKeys")
        public var releasedProjectKeys: [String]?
        public var url: String?

        public init(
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
        ) {
            self.assigneeType = assigneeType
            self.avatarId = avatarId
            self.categoryId = categoryId
            self.description = description
            self.issueSecurityScheme = issueSecurityScheme
            self.key = key
            self.lead = lead
            self.leadAccountId = leadAccountId
            self.name = name
            self.notificationScheme = notificationScheme
            self.permissionScheme = permissionScheme
            self.releasedProjectKeys = releasedProjectKeys
            self.url = url
        }
    }
}

extension AtlassianJiraContracts3.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteProjectIdOrKeyQuery2: Hashable, Sendable, Form.Coded {
        @Named("enableUndo")
        public var enableUndo: Bool?

        public init(enableUndo: Bool? = nil) {
            self.enableUndo = enableUndo
        }
    }
}

extension AtlassianJiraContracts3.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct LoadAvatarQuery: Hashable, Sendable, Form.Coded {
        public var x: Int32?
        public var y: Int32?
        public var size: Int32?

        public init(x: Int32? = nil, y: Int32? = nil, size: Int32? = nil) {
            self.x = x
            self.y = y
            self.size = size
        }
    }
}

extension AtlassianJiraContracts3.Project.Request.Create.AssigneeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_LEAD": .projectLead
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectLead: "PROJECT_LEAD"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts3.Project.Request.Create.ProjectTemplateKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "com.pyxis.greenhopper.jira:gh-simplified-agility-kanban": .comPyxisGreenhopperJiraGhSimplifiedAgilityKanban
            case "com.pyxis.greenhopper.jira:gh-simplified-agility-scrum": .comPyxisGreenhopperJiraGhSimplifiedAgilityScrum
            case "com.pyxis.greenhopper.jira:gh-simplified-basic": .comPyxisGreenhopperJiraGhSimplifiedBasic
            case "com.pyxis.greenhopper.jira:gh-simplified-kanban-classic": .comPyxisGreenhopperJiraGhSimplifiedKanbanClassic
            case "com.pyxis.greenhopper.jira:gh-simplified-scrum-classic": .comPyxisGreenhopperJiraGhSimplifiedScrumClassic
            case "com.pyxis.greenhopper.jira:gh-cross-team-template": .comPyxisGreenhopperJiraGhCrossTeamTemplate
            case "com.pyxis.greenhopper.jira:gh-cross-team-planning-template": .comPyxisGreenhopperJiraGhCrossTeamPlanningTemplate
            case "com.atlassian.servicedesk:simplified-it-service-management": .comAtlassianServicedeskSimplifiedItServiceManagement
            case "com.atlassian.servicedesk:simplified-it-service-management-basic": .comAtlassianServicedeskSimplifiedItServiceManagementBasic
            case "com.atlassian.servicedesk:simplified-internal-service-desk": .comAtlassianServicedeskSimplifiedInternalServiceDesk
            case "com.atlassian.servicedesk:simplified-external-service-desk": .comAtlassianServicedeskSimplifiedExternalServiceDesk
            case "com.atlassian.servicedesk:simplified-hr-service-desk": .comAtlassianServicedeskSimplifiedHrServiceDesk
            case "com.atlassian.servicedesk:simplified-facilities-service-desk": .comAtlassianServicedeskSimplifiedFacilitiesServiceDesk
            case "com.atlassian.servicedesk:simplified-legal-service-desk": .comAtlassianServicedeskSimplifiedLegalServiceDesk
            case "com.atlassian.servicedesk:simplified-marketing-service-desk": .comAtlassianServicedeskSimplifiedMarketingServiceDesk
            case "com.atlassian.servicedesk:simplified-finance-service-desk": .comAtlassianServicedeskSimplifiedFinanceServiceDesk
            case "com.atlassian.servicedesk:simplified-analytics-service-desk": .comAtlassianServicedeskSimplifiedAnalyticsServiceDesk
            case "com.atlassian.servicedesk:simplified-design-service-desk": .comAtlassianServicedeskSimplifiedDesignServiceDesk
            case "com.atlassian.servicedesk:simplified-sales-service-desk": .comAtlassianServicedeskSimplifiedSalesServiceDesk
            case "com.atlassian.servicedesk:simplified-halp-service-desk": .comAtlassianServicedeskSimplifiedHalpServiceDesk
            case "com.atlassian.servicedesk:next-gen-it-service-desk": .comAtlassianServicedeskNextGenItServiceDesk
            case "com.atlassian.servicedesk:next-gen-hr-service-desk": .comAtlassianServicedeskNextGenHrServiceDesk
            case "com.atlassian.servicedesk:next-gen-legal-service-desk": .comAtlassianServicedeskNextGenLegalServiceDesk
            case "com.atlassian.servicedesk:next-gen-marketing-service-desk": .comAtlassianServicedeskNextGenMarketingServiceDesk
            case "com.atlassian.servicedesk:next-gen-facilities-service-desk": .comAtlassianServicedeskNextGenFacilitiesServiceDesk
            case "com.atlassian.servicedesk:next-gen-analytics-service-desk": .comAtlassianServicedeskNextGenAnalyticsServiceDesk
            case "com.atlassian.servicedesk:next-gen-finance-service-desk": .comAtlassianServicedeskNextGenFinanceServiceDesk
            case "com.atlassian.servicedesk:next-gen-design-service-desk": .comAtlassianServicedeskNextGenDesignServiceDesk
            case "com.atlassian.servicedesk:next-gen-sales-service-desk": .comAtlassianServicedeskNextGenSalesServiceDesk
            case "com.atlassian.servicedesk:company-managed-blank-service-project": .comAtlassianServicedeskCompanyManagedBlankServiceProject
            case "com.atlassian.servicedesk:company-managed-general-service-project": .comAtlassianServicedeskCompanyManagedGeneralServiceProject
            case "com.atlassian.servicedesk:team-managed-general-service-project": .comAtlassianServicedeskTeamManagedGeneralServiceProject
            case "com.atlassian.jira-core-project-templates:jira-core-simplified-content-management": .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedContentManagement
            case "com.atlassian.jira-core-project-templates:jira-core-simplified-document-approval": .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedDocumentApproval
            case "com.atlassian.jira-core-project-templates:jira-core-simplified-lead-tracking": .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedLeadTracking
            case "com.atlassian.jira-core-project-templates:jira-core-simplified-process-control": .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedProcessControl
            case "com.atlassian.jira-core-project-templates:jira-core-simplified-procurement": .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedProcurement
            case "com.atlassian.jira-core-project-templates:jira-core-simplified-project-management": .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedProjectManagement
            case "com.atlassian.jira-core-project-templates:jira-core-simplified-recruitment": .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedRecruitment
            case "com.atlassian.jira-core-project-templates:jira-core-simplified-task-": .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedTask
            case "com.atlassian.jcs:customer-service-management": .comAtlassianJcsCustomerServiceManagement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comPyxisGreenhopperJiraGhSimplifiedAgilityKanban: "com.pyxis.greenhopper.jira:gh-simplified-agility-kanban"
        case .comPyxisGreenhopperJiraGhSimplifiedAgilityScrum: "com.pyxis.greenhopper.jira:gh-simplified-agility-scrum"
        case .comPyxisGreenhopperJiraGhSimplifiedBasic: "com.pyxis.greenhopper.jira:gh-simplified-basic"
        case .comPyxisGreenhopperJiraGhSimplifiedKanbanClassic: "com.pyxis.greenhopper.jira:gh-simplified-kanban-classic"
        case .comPyxisGreenhopperJiraGhSimplifiedScrumClassic: "com.pyxis.greenhopper.jira:gh-simplified-scrum-classic"
        case .comPyxisGreenhopperJiraGhCrossTeamTemplate: "com.pyxis.greenhopper.jira:gh-cross-team-template"
        case .comPyxisGreenhopperJiraGhCrossTeamPlanningTemplate: "com.pyxis.greenhopper.jira:gh-cross-team-planning-template"
        case .comAtlassianServicedeskSimplifiedItServiceManagement: "com.atlassian.servicedesk:simplified-it-service-management"
        case .comAtlassianServicedeskSimplifiedItServiceManagementBasic: "com.atlassian.servicedesk:simplified-it-service-management-basic"
        case .comAtlassianServicedeskSimplifiedInternalServiceDesk: "com.atlassian.servicedesk:simplified-internal-service-desk"
        case .comAtlassianServicedeskSimplifiedExternalServiceDesk: "com.atlassian.servicedesk:simplified-external-service-desk"
        case .comAtlassianServicedeskSimplifiedHrServiceDesk: "com.atlassian.servicedesk:simplified-hr-service-desk"
        case .comAtlassianServicedeskSimplifiedFacilitiesServiceDesk: "com.atlassian.servicedesk:simplified-facilities-service-desk"
        case .comAtlassianServicedeskSimplifiedLegalServiceDesk: "com.atlassian.servicedesk:simplified-legal-service-desk"
        case .comAtlassianServicedeskSimplifiedMarketingServiceDesk: "com.atlassian.servicedesk:simplified-marketing-service-desk"
        case .comAtlassianServicedeskSimplifiedFinanceServiceDesk: "com.atlassian.servicedesk:simplified-finance-service-desk"
        case .comAtlassianServicedeskSimplifiedAnalyticsServiceDesk: "com.atlassian.servicedesk:simplified-analytics-service-desk"
        case .comAtlassianServicedeskSimplifiedDesignServiceDesk: "com.atlassian.servicedesk:simplified-design-service-desk"
        case .comAtlassianServicedeskSimplifiedSalesServiceDesk: "com.atlassian.servicedesk:simplified-sales-service-desk"
        case .comAtlassianServicedeskSimplifiedHalpServiceDesk: "com.atlassian.servicedesk:simplified-halp-service-desk"
        case .comAtlassianServicedeskNextGenItServiceDesk: "com.atlassian.servicedesk:next-gen-it-service-desk"
        case .comAtlassianServicedeskNextGenHrServiceDesk: "com.atlassian.servicedesk:next-gen-hr-service-desk"
        case .comAtlassianServicedeskNextGenLegalServiceDesk: "com.atlassian.servicedesk:next-gen-legal-service-desk"
        case .comAtlassianServicedeskNextGenMarketingServiceDesk: "com.atlassian.servicedesk:next-gen-marketing-service-desk"
        case .comAtlassianServicedeskNextGenFacilitiesServiceDesk: "com.atlassian.servicedesk:next-gen-facilities-service-desk"
        case .comAtlassianServicedeskNextGenAnalyticsServiceDesk: "com.atlassian.servicedesk:next-gen-analytics-service-desk"
        case .comAtlassianServicedeskNextGenFinanceServiceDesk: "com.atlassian.servicedesk:next-gen-finance-service-desk"
        case .comAtlassianServicedeskNextGenDesignServiceDesk: "com.atlassian.servicedesk:next-gen-design-service-desk"
        case .comAtlassianServicedeskNextGenSalesServiceDesk: "com.atlassian.servicedesk:next-gen-sales-service-desk"
        case .comAtlassianServicedeskCompanyManagedBlankServiceProject: "com.atlassian.servicedesk:company-managed-blank-service-project"
        case .comAtlassianServicedeskCompanyManagedGeneralServiceProject: "com.atlassian.servicedesk:company-managed-general-service-project"
        case .comAtlassianServicedeskTeamManagedGeneralServiceProject: "com.atlassian.servicedesk:team-managed-general-service-project"
        case .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedContentManagement: "com.atlassian.jira-core-project-templates:jira-core-simplified-content-management"
        case .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedDocumentApproval: "com.atlassian.jira-core-project-templates:jira-core-simplified-document-approval"
        case .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedLeadTracking: "com.atlassian.jira-core-project-templates:jira-core-simplified-lead-tracking"
        case .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedProcessControl: "com.atlassian.jira-core-project-templates:jira-core-simplified-process-control"
        case .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedProcurement: "com.atlassian.jira-core-project-templates:jira-core-simplified-procurement"
        case .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedProjectManagement: "com.atlassian.jira-core-project-templates:jira-core-simplified-project-management"
        case .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedRecruitment: "com.atlassian.jira-core-project-templates:jira-core-simplified-recruitment"
        case .comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedTask: "com.atlassian.jira-core-project-templates:jira-core-simplified-task-"
        case .comAtlassianJcsCustomerServiceManagement: "com.atlassian.jcs:customer-service-management"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts3.Project.Request.Create.ProjectTypeKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "software": .software
            case "service_desk": .serviceDesk
            case "business": .business
            case "customer_service": .customerService
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .software: "software"
        case .serviceDesk: "service_desk"
        case .business: "business"
        case .customerService: "customer_service"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts3.Project.Request.Create {
    public enum AssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectLead
        case unassigned
        case other(String)
    }
}

extension AtlassianJiraContracts3.Project.Request.Create {
    public enum ProjectTemplateKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comPyxisGreenhopperJiraGhSimplifiedAgilityKanban
        case comPyxisGreenhopperJiraGhSimplifiedAgilityScrum
        case comPyxisGreenhopperJiraGhSimplifiedBasic
        case comPyxisGreenhopperJiraGhSimplifiedKanbanClassic
        case comPyxisGreenhopperJiraGhSimplifiedScrumClassic
        case comPyxisGreenhopperJiraGhCrossTeamTemplate
        case comPyxisGreenhopperJiraGhCrossTeamPlanningTemplate
        case comAtlassianServicedeskSimplifiedItServiceManagement
        case comAtlassianServicedeskSimplifiedItServiceManagementBasic
        case comAtlassianServicedeskSimplifiedInternalServiceDesk
        case comAtlassianServicedeskSimplifiedExternalServiceDesk
        case comAtlassianServicedeskSimplifiedHrServiceDesk
        case comAtlassianServicedeskSimplifiedFacilitiesServiceDesk
        case comAtlassianServicedeskSimplifiedLegalServiceDesk
        case comAtlassianServicedeskSimplifiedMarketingServiceDesk
        case comAtlassianServicedeskSimplifiedFinanceServiceDesk
        case comAtlassianServicedeskSimplifiedAnalyticsServiceDesk
        case comAtlassianServicedeskSimplifiedDesignServiceDesk
        case comAtlassianServicedeskSimplifiedSalesServiceDesk
        case comAtlassianServicedeskSimplifiedHalpServiceDesk
        case comAtlassianServicedeskNextGenItServiceDesk
        case comAtlassianServicedeskNextGenHrServiceDesk
        case comAtlassianServicedeskNextGenLegalServiceDesk
        case comAtlassianServicedeskNextGenMarketingServiceDesk
        case comAtlassianServicedeskNextGenFacilitiesServiceDesk
        case comAtlassianServicedeskNextGenAnalyticsServiceDesk
        case comAtlassianServicedeskNextGenFinanceServiceDesk
        case comAtlassianServicedeskNextGenDesignServiceDesk
        case comAtlassianServicedeskNextGenSalesServiceDesk
        case comAtlassianServicedeskCompanyManagedBlankServiceProject
        case comAtlassianServicedeskCompanyManagedGeneralServiceProject
        case comAtlassianServicedeskTeamManagedGeneralServiceProject
        case comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedContentManagement
        case comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedDocumentApproval
        case comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedLeadTracking
        case comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedProcessControl
        case comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedProcurement
        case comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedProjectManagement
        case comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedRecruitment
        case comAtlassianJiraCoreProjectTemplatesJiraCoreSimplifiedTask
        case comAtlassianJcsCustomerServiceManagement
        case other(String)
    }
}

extension AtlassianJiraContracts3.Project.Request.Create {
    public enum ProjectTypeKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case software
        case serviceDesk
        case business
        case customerService
        case other(String)
    }
}

extension AtlassianJiraContracts3.Project.Request.Update.AssigneeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_LEAD": .projectLead
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectLead: "PROJECT_LEAD"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts3.Project.Request.Update {
    public enum AssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectLead
        case unassigned
        case other(String)
    }
}
