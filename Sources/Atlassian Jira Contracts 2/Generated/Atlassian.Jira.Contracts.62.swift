public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issuesecurityschemes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Level: Level.Interface, Sendable {
        public protocol Interface {
            var `default`: AtlassianJiraContracts2.Issuesecurityschemes.Level.Default { get }
            var member: AtlassianJiraContracts2.Issuesecurityschemes.Level.Member { get }
            func list(_ query: AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecurityLevelPage
            func update(schemeId: String, _ request: AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.UpdateSchemeIdRequest) async throws(Atlassian.Jira.Failure)
            func update(schemeId: String, levelId: String, _ request: AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.UpdateSchemeIdLevelId) async throws(Atlassian.Jira.Failure)
            func delete(
                schemeId: String,
                levelId: String,
                _ query: AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.DeleteQuery
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?>
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuesecurityschemes/level"
        HTTP.Query.form(AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.UpdateSchemeIdRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuesecurityschemes"
        \.schemeId
        "level"
        HTTP.Body.json(AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.UpdateSchemeIdRequest.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.UpdateSchemeIdLevelId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuesecurityschemes"
        \.schemeId
        "level"
        \.levelId
        HTTP.Body.json(AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.UpdateSchemeIdLevelId.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issuesecurityschemes"
        \.schemeId
        "level"
        \.levelId
        HTTP.Query.form(AtlassianJiraContracts2.Issuesecurityschemes.Level.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Atlassian.Jira.TaskProgressOfAny.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder)), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        public var id: [String]?
        @Named("schemeId")
        public var schemeId: [String]?
        @Named("onlyDefault")
        public var onlyDefault: Bool?

        public init(startAt: String? = nil, maxResults: String? = nil, id: [String]? = nil, schemeId: [String]? = nil, onlyDefault: Bool? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.schemeId = schemeId
            self.onlyDefault = onlyDefault
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSchemeIdRequest: Hashable, Sendable, JSON.Coded {
        public var levels: [Atlassian.Jira.SecuritySchemeLevel]?

        public init(levels: [Atlassian.Jira.SecuritySchemeLevel]? = nil) {
            self.levels = levels
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSchemeIdLevelId: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(description: String? = nil, name: String? = nil, additional: [String: JSON] = [:]) {
            self.description = description
            self.name = name
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("replaceWith")
        public var replaceWith: String?

        public init(replaceWith: String? = nil) {
            self.replaceWith = replaceWith
        }
    }
}
