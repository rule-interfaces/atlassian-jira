public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            func get(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectEmailAddress
            func update(projectIdOrKey: String, _ request: AtlassianJiraContracts3.Project.Email.Request.Update) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Project.Email: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Email.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/project/type/{}")
        "rest/api/3/project"
        \.projectIdOrKey
        "email"
    }
}

extension AtlassianJiraContracts3.Project.Email.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/project"
        \.projectIdOrKey
        "email"
        HTTP.Body.json(AtlassianJiraContracts3.Project.Email.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Project.Email {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Email.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String?
        @Named("emailAddressStatus")
        public var emailAddressStatus: [String]?

        public init(emailAddress: String? = nil, emailAddressStatus: [String]? = nil) {
            self.emailAddress = emailAddress
            self.emailAddressStatus = emailAddressStatus
        }
    }
}
