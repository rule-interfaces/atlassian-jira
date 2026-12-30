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

extension AtlassianJiraContracts2.Issue.Agents.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func get(
                issueIdOrKey: String,
                conversationId: String,
                _ query: AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories.Request.GetQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AgentSessionRepositories
        }
    }
}

extension AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "agents/sessions"
        \.conversationId
        "repositories"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("repositorySearch")
        public var repositorySearch: String?
        @Named("selectedRepositoryId")
        public var selectedRepositoryId: String?

        public init(repositorySearch: String? = nil, selectedRepositoryId: String? = nil) {
            self.repositorySearch = repositorySearch
            self.selectedRepositoryId = selectedRepositoryId
        }
    }
}
