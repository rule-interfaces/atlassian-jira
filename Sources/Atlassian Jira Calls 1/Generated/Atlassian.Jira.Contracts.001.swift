public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Contracts_4
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var agents: AtlassianJiraContracts1.Agents { get }
            var announcementBanner: AtlassianJiraContracts1.AnnouncementBanner { get }
            var app: AtlassianJiraContracts1.App { get }
            var applicationProperties: AtlassianJiraContracts1.ApplicationProperties { get }
            var applicationrole: AtlassianJiraContracts1.Applicationrole { get }
            var attachment: AtlassianJiraContracts1.Attachment { get }
            var auditing: AtlassianJiraContracts1.Auditing { get }
            var avatar: AtlassianJiraContracts1.Avatar { get }
            var bulk: AtlassianJiraContracts1.Bulk { get }
            var changelog: AtlassianJiraContracts1.Changelog { get }
            var classificationLevels: AtlassianJiraContracts1.ClassificationLevels { get }
            var comment: AtlassianJiraContracts1.Comment { get }
            var component: AtlassianJiraContracts1.Component { get }
            var config: AtlassianJiraContracts1.Config { get }
            var configuration: AtlassianJiraContracts1.Configuration { get }
            var customFieldOption: AtlassianJiraContracts1.CustomFieldOption { get }
            var dashboard: AtlassianJiraContracts1.Dashboard { get }
            var dataPolicy: AtlassianJiraContracts1.DataPolicy { get }
            var events: AtlassianJiraContracts1.Events { get }
            var expression: AtlassianJiraContracts1.Expression { get }
            var field: AtlassianJiraContracts1.Field { get }
            var fieldconfiguration: AtlassianJiraContracts1.Fieldconfiguration { get }
            var fieldconfigurationscheme: AtlassianJiraContracts1.Fieldconfigurationscheme { get }
            var filter: AtlassianJiraContracts2.Filter { get }
            var forge: AtlassianJiraContracts2.Forge { get }
            var group: AtlassianJiraContracts2.Group { get }
            var groups: AtlassianJiraContracts2.Groups { get }
            var groupuserpicker: AtlassianJiraContracts2.Groupuserpicker { get }
            var instance: AtlassianJiraContracts2.Instance { get }
            var invalidJqlsAccessLog: AtlassianJiraContracts2.InvalidJqlsAccessLog { get }
            var issue: AtlassianJiraContracts2.Issue { get }
            var issueLink: AtlassianJiraContracts2.IssueLink { get }
            var issueLinkType: AtlassianJiraContracts2.IssueLinkType { get }
            var issues: AtlassianJiraContracts2.Issues { get }
            var issuesecurityschemes: AtlassianJiraContracts2.Issuesecurityschemes { get }
            var issuetype: AtlassianJiraContracts2.Issuetype { get }
            var issuetypescheme: AtlassianJiraContracts2.Issuetypescheme { get }
            var issuetypescreenscheme: AtlassianJiraContracts2.Issuetypescreenscheme { get }
            var jql: AtlassianJiraContracts2.Jql { get }
            var label: AtlassianJiraContracts3.Label { get }
            var license: AtlassianJiraContracts3.License { get }
            var mypermissions: AtlassianJiraContracts3.Mypermissions { get }
            var mypreferences: AtlassianJiraContracts3.Mypreferences { get }
            var myself: AtlassianJiraContracts3.Myself { get }
            var notificationscheme: AtlassianJiraContracts3.Notificationscheme { get }
            var permissions: AtlassianJiraContracts3.Permissions { get }
            var permissionscheme: AtlassianJiraContracts3.Permissionscheme { get }
            var plans: AtlassianJiraContracts3.Plans { get }
            var policies: AtlassianJiraContracts3.Policies { get }
            var priority: AtlassianJiraContracts3.Priority { get }
            var priorityscheme: AtlassianJiraContracts3.Priorityscheme { get }
            var project: AtlassianJiraContracts3.Project { get }
            var projectTemplate: AtlassianJiraContracts3.ProjectTemplate { get }
            var projectCategory: AtlassianJiraContracts3.ProjectCategory { get }
            var projects: AtlassianJiraContracts3.Projects { get }
            var projectvalidate: AtlassianJiraContracts3.Projectvalidate { get }
            var redact: AtlassianJiraContracts3.Redact { get }
            var resolution: AtlassianJiraContracts3.Resolution { get }
            var role: AtlassianJiraContracts3.Role { get }
            var screens: AtlassianJiraContracts3.Screens { get }
            var screenscheme: AtlassianJiraContracts4.Screenscheme { get }
            var search: AtlassianJiraContracts4.Search { get }
            var securitylevel: AtlassianJiraContracts4.Securitylevel { get }
            var serverInfo: AtlassianJiraContracts4.ServerInfo { get }
            var settings: AtlassianJiraContracts4.Settings { get }
            var status: AtlassianJiraContracts4.Status { get }
            var statuscategory: AtlassianJiraContracts4.Statuscategory { get }
            var statuses: AtlassianJiraContracts4.Statuses { get }
            var task: AtlassianJiraContracts4.Task { get }
            var uiModifications: AtlassianJiraContracts4.UiModifications { get }
            var universalAvatar: AtlassianJiraContracts4.UniversalAvatar { get }
            var user: AtlassianJiraContracts4.User { get }
            var users: AtlassianJiraContracts4.Users { get }
            var version: AtlassianJiraContracts4.Version { get }
            var webhook: AtlassianJiraContracts4.Webhook { get }
            var workflow: AtlassianJiraContracts4.Workflow { get }
            var workflows: AtlassianJiraContracts4.Workflows { get }
            var workflowscheme: AtlassianJiraContracts4.Workflowscheme { get }
            var worklog: AtlassianJiraContracts4.Worklog { get }
            var rest: AtlassianJiraContracts4.Rest { get }
        }
    }
}

extension AtlassianJiraContracts.API: HTTP.Interface {}

extension AtlassianJiraContracts.API {
    public typealias Agents = AtlassianJiraContracts1.Agents
}

extension AtlassianJiraContracts.API {
    public typealias AnnouncementBanner = AtlassianJiraContracts1.AnnouncementBanner
}

extension AtlassianJiraContracts.API {
    public typealias App = AtlassianJiraContracts1.App
}

extension AtlassianJiraContracts.API {
    public typealias ApplicationProperties = AtlassianJiraContracts1.ApplicationProperties
}

extension AtlassianJiraContracts.API {
    public typealias Applicationrole = AtlassianJiraContracts1.Applicationrole
}

extension AtlassianJiraContracts.API {
    public typealias Attachment = AtlassianJiraContracts1.Attachment
}

extension AtlassianJiraContracts.API {
    public typealias Auditing = AtlassianJiraContracts1.Auditing
}

extension AtlassianJiraContracts.API {
    public typealias Avatar = AtlassianJiraContracts1.Avatar
}

extension AtlassianJiraContracts.API {
    public typealias Bulk = AtlassianJiraContracts1.Bulk
}

extension AtlassianJiraContracts.API {
    public typealias Changelog = AtlassianJiraContracts1.Changelog
}

extension AtlassianJiraContracts.API {
    public typealias ClassificationLevels = AtlassianJiraContracts1.ClassificationLevels
}

extension AtlassianJiraContracts.API {
    public typealias Comment = AtlassianJiraContracts1.Comment
}

extension AtlassianJiraContracts.API {
    public typealias Component = AtlassianJiraContracts1.Component
}

extension AtlassianJiraContracts.API {
    public typealias Config = AtlassianJiraContracts1.Config
}

extension AtlassianJiraContracts.API {
    public typealias Configuration = AtlassianJiraContracts1.Configuration
}

extension AtlassianJiraContracts.API {
    public typealias CustomFieldOption = AtlassianJiraContracts1.CustomFieldOption
}

extension AtlassianJiraContracts.API {
    public typealias Dashboard = AtlassianJiraContracts1.Dashboard
}

extension AtlassianJiraContracts.API {
    public typealias DataPolicy = AtlassianJiraContracts1.DataPolicy
}

extension AtlassianJiraContracts.API {
    public typealias Events = AtlassianJiraContracts1.Events
}

extension AtlassianJiraContracts.API {
    public typealias Expression = AtlassianJiraContracts1.Expression
}

extension AtlassianJiraContracts.API {
    public typealias Field = AtlassianJiraContracts1.Field
}

extension AtlassianJiraContracts.API {
    public typealias Fieldconfiguration = AtlassianJiraContracts1.Fieldconfiguration
}

extension AtlassianJiraContracts.API {
    public typealias Fieldconfigurationscheme = AtlassianJiraContracts1.Fieldconfigurationscheme
}

extension AtlassianJiraContracts.API {
    public typealias Filter = AtlassianJiraContracts2.Filter
}

extension AtlassianJiraContracts.API {
    public typealias Forge = AtlassianJiraContracts2.Forge
}

extension AtlassianJiraContracts.API {
    public typealias Group = AtlassianJiraContracts2.Group
}

extension AtlassianJiraContracts.API {
    public typealias Groups = AtlassianJiraContracts2.Groups
}

extension AtlassianJiraContracts.API {
    public typealias Groupuserpicker = AtlassianJiraContracts2.Groupuserpicker
}

extension AtlassianJiraContracts.API {
    public typealias Instance = AtlassianJiraContracts2.Instance
}

extension AtlassianJiraContracts.API {
    public typealias InvalidJqlsAccessLog = AtlassianJiraContracts2.InvalidJqlsAccessLog
}

extension AtlassianJiraContracts.API {
    public typealias Issue = AtlassianJiraContracts2.Issue
}

extension AtlassianJiraContracts.API {
    public typealias IssueLink = AtlassianJiraContracts2.IssueLink
}

extension AtlassianJiraContracts.API {
    public typealias IssueLinkType = AtlassianJiraContracts2.IssueLinkType
}

extension AtlassianJiraContracts.API {
    public typealias Issues = AtlassianJiraContracts2.Issues
}

extension AtlassianJiraContracts.API {
    public typealias Issuesecurityschemes = AtlassianJiraContracts2.Issuesecurityschemes
}

extension AtlassianJiraContracts.API {
    public typealias Issuetype = AtlassianJiraContracts2.Issuetype
}

extension AtlassianJiraContracts.API {
    public typealias Issuetypescheme = AtlassianJiraContracts2.Issuetypescheme
}

extension AtlassianJiraContracts.API {
    public typealias Issuetypescreenscheme = AtlassianJiraContracts2.Issuetypescreenscheme
}

extension AtlassianJiraContracts.API {
    public typealias Jql = AtlassianJiraContracts2.Jql
}

extension AtlassianJiraContracts.API {
    public typealias Label = AtlassianJiraContracts3.Label
}

extension AtlassianJiraContracts.API {
    public typealias License = AtlassianJiraContracts3.License
}

extension AtlassianJiraContracts.API {
    public typealias Mypermissions = AtlassianJiraContracts3.Mypermissions
}

extension AtlassianJiraContracts.API {
    public typealias Mypreferences = AtlassianJiraContracts3.Mypreferences
}

extension AtlassianJiraContracts.API {
    public typealias Myself = AtlassianJiraContracts3.Myself
}

extension AtlassianJiraContracts.API {
    public typealias Notificationscheme = AtlassianJiraContracts3.Notificationscheme
}

extension AtlassianJiraContracts.API {
    public typealias Permissions = AtlassianJiraContracts3.Permissions
}

extension AtlassianJiraContracts.API {
    public typealias Permissionscheme = AtlassianJiraContracts3.Permissionscheme
}

extension AtlassianJiraContracts.API {
    public typealias Plans = AtlassianJiraContracts3.Plans
}

extension AtlassianJiraContracts.API {
    public typealias Policies = AtlassianJiraContracts3.Policies
}

extension AtlassianJiraContracts.API {
    public typealias Priority = AtlassianJiraContracts3.Priority
}

extension AtlassianJiraContracts.API {
    public typealias Priorityscheme = AtlassianJiraContracts3.Priorityscheme
}

extension AtlassianJiraContracts.API {
    public typealias Project = AtlassianJiraContracts3.Project
}

extension AtlassianJiraContracts.API {
    public typealias ProjectTemplate = AtlassianJiraContracts3.ProjectTemplate
}

extension AtlassianJiraContracts.API {
    public typealias ProjectCategory = AtlassianJiraContracts3.ProjectCategory
}

extension AtlassianJiraContracts.API {
    public typealias Projects = AtlassianJiraContracts3.Projects
}

extension AtlassianJiraContracts.API {
    public typealias Projectvalidate = AtlassianJiraContracts3.Projectvalidate
}

extension AtlassianJiraContracts.API {
    public typealias Redact = AtlassianJiraContracts3.Redact
}

extension AtlassianJiraContracts.API {
    public typealias Resolution = AtlassianJiraContracts3.Resolution
}

extension AtlassianJiraContracts.API {
    public typealias Role = AtlassianJiraContracts3.Role
}

extension AtlassianJiraContracts.API {
    public typealias Screens = AtlassianJiraContracts3.Screens
}

extension AtlassianJiraContracts.API {
    public typealias Screenscheme = AtlassianJiraContracts4.Screenscheme
}

extension AtlassianJiraContracts.API {
    public typealias Search = AtlassianJiraContracts4.Search
}

extension AtlassianJiraContracts.API {
    public typealias Securitylevel = AtlassianJiraContracts4.Securitylevel
}

extension AtlassianJiraContracts.API {
    public typealias ServerInfo = AtlassianJiraContracts4.ServerInfo
}

extension AtlassianJiraContracts.API {
    public typealias Settings = AtlassianJiraContracts4.Settings
}

extension AtlassianJiraContracts.API {
    public typealias Status = AtlassianJiraContracts4.Status
}

extension AtlassianJiraContracts.API {
    public typealias Statuscategory = AtlassianJiraContracts4.Statuscategory
}

extension AtlassianJiraContracts.API {
    public typealias Statuses = AtlassianJiraContracts4.Statuses
}

extension AtlassianJiraContracts.API {
    public typealias Task = AtlassianJiraContracts4.Task
}

extension AtlassianJiraContracts.API {
    public typealias UiModifications = AtlassianJiraContracts4.UiModifications
}

extension AtlassianJiraContracts.API {
    public typealias UniversalAvatar = AtlassianJiraContracts4.UniversalAvatar
}

extension AtlassianJiraContracts.API {
    public typealias User = AtlassianJiraContracts4.User
}

extension AtlassianJiraContracts.API {
    public typealias Users = AtlassianJiraContracts4.Users
}

extension AtlassianJiraContracts.API {
    public typealias Version = AtlassianJiraContracts4.Version
}

extension AtlassianJiraContracts.API {
    public typealias Webhook = AtlassianJiraContracts4.Webhook
}

extension AtlassianJiraContracts.API {
    public typealias Workflow = AtlassianJiraContracts4.Workflow
}

extension AtlassianJiraContracts.API {
    public typealias Workflows = AtlassianJiraContracts4.Workflows
}

extension AtlassianJiraContracts.API {
    public typealias Workflowscheme = AtlassianJiraContracts4.Workflowscheme
}

extension AtlassianJiraContracts.API {
    public typealias Worklog = AtlassianJiraContracts4.Worklog
}

extension AtlassianJiraContracts.API {
    public typealias Rest = AtlassianJiraContracts4.Rest
}
