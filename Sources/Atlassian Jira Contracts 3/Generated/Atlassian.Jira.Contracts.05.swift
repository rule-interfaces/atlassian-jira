public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mypermissions: Mypermissions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts3.Mypermissions.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Permissions
        }
    }
}

extension AtlassianJiraContracts3.Mypermissions: HTTP.Interface {}

extension AtlassianJiraContracts3.Mypermissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/mypermissions"
        HTTP.Query.form(AtlassianJiraContracts3.Mypermissions.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Mypermissions {
    public enum Request {}
}

extension AtlassianJiraContracts3.Mypermissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectKey")
        public var projectKey: String?
        @Named("projectId")
        public var projectId: String?
        @Named("issueKey")
        public var issueKey: String?
        @Named("issueId")
        public var issueId: String?
        public var permissions: String?
        @Named("projectUuid")
        public var projectUuid: String?
        @Named("projectConfigurationUuid")
        public var projectConfigurationUuid: String?
        @Named("commentId")
        public var commentId: String?

        public init(
            projectKey: String? = nil,
            projectId: String? = nil,
            issueKey: String? = nil,
            issueId: String? = nil,
            permissions: String? = nil,
            projectUuid: String? = nil,
            projectConfigurationUuid: String? = nil,
            commentId: String? = nil
        ) {
            self.projectKey = projectKey
            self.projectId = projectId
            self.issueKey = issueKey
            self.issueId = issueId
            self.permissions = permissions
            self.projectUuid = projectUuid
            self.projectConfigurationUuid = projectConfigurationUuid
            self.commentId = commentId
        }
    }
}
