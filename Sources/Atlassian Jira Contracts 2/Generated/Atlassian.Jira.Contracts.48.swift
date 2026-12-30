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
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transitions: Transitions.Interface, Sendable {
        public protocol Interface {
            func list(issueIdOrKey: String, _ query: AtlassianJiraContracts2.Issue.Transitions.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Transitions
            func perform(
                issueIdOrKey: String,
                _ query: AtlassianJiraContracts2.Issue.Transitions.Request.PerformQuery,
                _ request: AtlassianJiraContracts2.Issue.Transitions.Request.Perform
            ) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issue.Transitions: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Transitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "transitions"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Transitions.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Transitions.Perform: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "transitions"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Transitions.Request.PerformQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Transitions.Request.Perform.self)
    }
}

extension AtlassianJiraContracts2.Issue.Transitions {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Transitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        @Named("transitionId")
        public var transitionId: String?
        @Named("skipRemoteOnlyCondition")
        public var skipRemoteOnlyCondition: Bool?
        @Named("includeUnavailableTransitions")
        public var includeUnavailableTransitions: Bool?
        @Named("sortByOpsBarAndStatus")
        public var sortByOpsBarAndStatus: Bool?

        public init(expand: String? = nil, transitionId: String? = nil, skipRemoteOnlyCondition: Bool? = nil, includeUnavailableTransitions: Bool? = nil, sortByOpsBarAndStatus: Bool? = nil) {
            self.expand = expand
            self.transitionId = transitionId
            self.skipRemoteOnlyCondition = skipRemoteOnlyCondition
            self.includeUnavailableTransitions = includeUnavailableTransitions
            self.sortByOpsBarAndStatus = sortByOpsBarAndStatus
        }
    }
}

extension AtlassianJiraContracts2.Issue.Transitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PerformQuery: Hashable, Sendable, Form.Coded {
        @Named("preferFieldAssociatedErrors")
        public var preferFieldAssociatedErrors: Bool?
        @Named("notifyUsers")
        public var notifyUsers: Bool?

        public init(preferFieldAssociatedErrors: Bool? = nil, notifyUsers: Bool? = nil) {
            self.preferFieldAssociatedErrors = preferFieldAssociatedErrors
            self.notifyUsers = notifyUsers
        }
    }
}

extension AtlassianJiraContracts2.Issue.Transitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Perform: Hashable, Sendable, JSON.Coded {
        public var fields: JSON?
        @Named("historyMetadata")
        public var historyMetadata: Atlassian.Jira.HistoryMetadata?
        public var properties: [Atlassian.Jira.EntityProperty]?
        public var transition: Atlassian.Jira.IssueTransition?
        public var update: [String: [Atlassian.Jira.FieldUpdateOperation]]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            fields: JSON? = nil,
            historyMetadata: Atlassian.Jira.HistoryMetadata? = nil,
            properties: [Atlassian.Jira.EntityProperty]? = nil,
            transition: Atlassian.Jira.IssueTransition? = nil,
            update: [String: [Atlassian.Jira.FieldUpdateOperation]]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.fields = fields
            self.historyMetadata = historyMetadata
            self.properties = properties
            self.transition = transition
            self.update = update
            self.additional = additional
        }
    }
}
