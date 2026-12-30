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

extension AtlassianJiraContracts2.Issuesecurityschemes.Level {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Member: Member.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecurityLevelMemberPage
            func update(schemeId: String, levelId: String, _ request: AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(schemeId: String, levelId: String, memberId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Member: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuesecurityschemes/level/member"
        HTTP.Query.form(AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuesecurityschemes"
        \.schemeId
        "level"
        \.levelId
        "member"
        HTTP.Body.json(AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issuesecurityschemes"
        \.schemeId
        "level"
        \.levelId
        "member"
        \.memberId
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Member {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        public var id: [String]?
        @Named("schemeId")
        public var schemeId: [String]?
        @Named("levelId")
        public var levelId: [String]?
        public var expand: String?

        public init(startAt: String? = nil, maxResults: String? = nil, id: [String]? = nil, schemeId: [String]? = nil, levelId: [String]? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.schemeId = schemeId
            self.levelId = levelId
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var members: [Atlassian.Jira.SecuritySchemeLevelMember]?

        public init(members: [Atlassian.Jira.SecuritySchemeLevelMember]? = nil) {
            self.members = members
        }
    }
}
