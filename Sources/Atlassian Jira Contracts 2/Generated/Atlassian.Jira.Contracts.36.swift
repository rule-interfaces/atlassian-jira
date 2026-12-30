public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var multi: AtlassianJiraContracts2.Issue.Properties.Multi { get }
            func set(_ request: AtlassianJiraContracts2.Issue.Properties.Request.SetRequest) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func update(
                propertyKey: String,
                _ request: AtlassianJiraContracts2.Issue.Properties.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(
                propertyKey: String,
                _ request: AtlassianJiraContracts2.Issue.Properties.Request.DeletePropertyKey
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func list(issueIdOrKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys
            func get(issueIdOrKey: String, propertyKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.EntityProperty
            func set(issueIdOrKey: String, propertyKey: String, _ request: JSON) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(issueIdOrKey: String, propertyKey: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issue.Properties: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Properties.SetRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue/properties"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Properties.Request.SetRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issue.Properties.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issue/properties"
        \.propertyKey
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Properties.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issue.Properties.DeletePropertyKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issue/properties"
        \.propertyKey
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Properties.Request.DeletePropertyKey.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issue.Properties.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "properties"
    }
}

extension AtlassianJiraContracts2.Issue.Properties.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/issue/createmeta/{}/issuetypes")
        "rest/api/3/issue"
        \.issueIdOrKey
        "properties"
        \.propertyKey
    }
}

extension AtlassianJiraContracts2.Issue.Properties.SetIssueIdOrKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issue"
        \.issueIdOrKey
        "properties"
        \.propertyKey
        HTTP.Body.json(JSON.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issue.Properties.DeleteIssueIdOrKey: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issue"
        \.issueIdOrKey
        "properties"
        \.propertyKey
    }
}

extension AtlassianJiraContracts2.Issue.Properties {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetRequest: Hashable, Sendable, JSON.Coded {
        @Named("entitiesIds")
        public var entitiesIds: [Int64]?
        public var properties: [String: JSON]?

        public init(entitiesIds: [Int64]? = nil, properties: [String: JSON]? = nil) {
            self.entitiesIds = entitiesIds
            self.properties = properties
        }
    }
}

extension AtlassianJiraContracts2.Issue.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var filter: Atlassian.Jira.IssueFilterForBulkPropertySet?
        public var value: JSON?

        public init(expression: String? = nil, filter: Atlassian.Jira.IssueFilterForBulkPropertySet? = nil, value: JSON? = nil) {
            self.expression = expression
            self.filter = filter
            self.value = value
        }
    }
}

extension AtlassianJiraContracts2.Issue.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletePropertyKey: Hashable, Sendable, JSON.Coded {
        @Named("currentValue")
        public var currentValue: JSON?
        @Named("entityIds")
        public var entityIds: [Int64]?

        public init(currentValue: JSON? = nil, entityIds: [Int64]? = nil) {
            self.currentValue = currentValue
            self.entityIds = entityIds
        }
    }
}
