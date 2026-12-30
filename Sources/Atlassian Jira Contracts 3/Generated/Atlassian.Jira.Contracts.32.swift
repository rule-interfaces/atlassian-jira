public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Priorityscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mappings: Mappings.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts3.Priorityscheme.Mappings.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityWithSequencePage
        }
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Mappings: HTTP.Interface {}

extension AtlassianJiraContracts3.Priorityscheme.Mappings.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/priorityscheme/mappings"
        HTTP.Body.json(AtlassianJiraContracts3.Priorityscheme.Mappings.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Mappings {
    public enum RequestValues {}
}

extension AtlassianJiraContracts3.Priorityscheme.Mappings.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        public var priorities: Atlassian.Jira.SuggestedMappingsForPrioritiesRequest?
        public var projects: Atlassian.Jira.SuggestedMappingsForProjectsRequest?
        @Named("schemeId")
        public var schemeId: Int64?
        @Named("startAt")
        public var startAt: Int64?

        public init(
            maxResults: Int32? = nil,
            priorities: Atlassian.Jira.SuggestedMappingsForPrioritiesRequest? = nil,
            projects: Atlassian.Jira.SuggestedMappingsForProjectsRequest? = nil,
            schemeId: Int64? = nil,
            startAt: Int64? = nil
        ) {
            self.maxResults = maxResults
            self.priorities = priorities
            self.projects = projects
            self.schemeId = schemeId
            self.startAt = startAt
        }
    }
}
