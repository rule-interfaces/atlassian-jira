public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssueLinkType: IssueLinkType.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLinkTypes
            func create(_ request: AtlassianJiraContracts2.IssueLinkType.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLinkType
            func get(issueLinkTypeId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLinkType
            func update(issueLinkTypeId: String, _ request: AtlassianJiraContracts2.IssueLinkType.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLinkType
            func delete(issueLinkTypeId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.IssueLinkType: HTTP.Interface {}

extension AtlassianJiraContracts2.IssueLinkType.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issueLinkType"
    }
}

extension AtlassianJiraContracts2.IssueLinkType.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issueLinkType"
        HTTP.Body.json(AtlassianJiraContracts2.IssueLinkType.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.IssueLinkType.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issueLinkType"
        \.issueLinkTypeId
    }
}

extension AtlassianJiraContracts2.IssueLinkType.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issueLinkType"
        \.issueLinkTypeId
        HTTP.Body.json(AtlassianJiraContracts2.IssueLinkType.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.IssueLinkType.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issueLinkType"
        \.issueLinkTypeId
    }
}

extension AtlassianJiraContracts2.IssueLinkType {
    public enum Request {}
}

extension AtlassianJiraContracts2.IssueLinkType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var inward: String?
        public var name: String?
        public var outward: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(id: String? = nil, inward: String? = nil, name: String? = nil, outward: String? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.id = id
            self.inward = inward
            self.name = name
            self.outward = outward
            self.`self` = _self
        }
    }
}

extension AtlassianJiraContracts2.IssueLinkType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var inward: String?
        public var name: String?
        public var outward: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(id: String? = nil, inward: String? = nil, name: String? = nil, outward: String? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.id = id
            self.inward = inward
            self.name = name
            self.outward = outward
            self.`self` = _self
        }
    }
}
