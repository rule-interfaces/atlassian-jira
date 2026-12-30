public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func get(connectKey: String, jiraIssueFieldsKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgress
            func create(
                connectKey: String,
                jiraIssueFieldsKey: String,
                _ query: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Request.CreateQuery
            ) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task: HTTP.Interface {}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/atlassian-connect/1/migration"
        \.connectKey
        \.jiraIssueFieldsKey
        "task"
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/atlassian-connect/1/migration"
        \.connectKey
        \.jiraIssueFieldsKey
        "task"
        HTTP.Query.form(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Request.CreateQuery.self)
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task {
    public enum Request {}
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("retriggerCompletedMigration")
        public var retriggerCompletedMigration: Bool?

        public init(retriggerCompletedMigration: Bool? = nil) {
            self.retriggerCompletedMigration = retriggerCompletedMigration
        }
    }
}
