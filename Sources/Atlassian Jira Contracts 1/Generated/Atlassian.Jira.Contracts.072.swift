public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Field {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Association: Association.Interface, Sendable {
        public protocol Interface {
            var project: AtlassianJiraContracts1.Field.Association.Project { get }
            func update(_ request: AtlassianJiraContracts1.Field.Association.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(_ request: AtlassianJiraContracts1.Field.Association.Request.Delete) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Association: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Association.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/field/association"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Association.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Field.Association.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/field/association"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Association.Request.Delete.self)
    }
}

extension AtlassianJiraContracts1.Field.Association {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Association.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("associationContexts")
        public var associationContexts: [Atlassian.Jira.AssociationContextObject]
        public var fields: [Atlassian.Jira.FieldIdentifierObject]

        public init(associationContexts: [Atlassian.Jira.AssociationContextObject], fields: [Atlassian.Jira.FieldIdentifierObject]) {
            self.associationContexts = associationContexts
            self.fields = fields
        }
    }
}

extension AtlassianJiraContracts1.Field.Association.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("associationContexts")
        public var associationContexts: [Atlassian.Jira.AssociationContextObject]
        public var fields: [Atlassian.Jira.FieldIdentifierObject]

        public init(associationContexts: [Atlassian.Jira.AssociationContextObject], fields: [Atlassian.Jira.FieldIdentifierObject]) {
            self.associationContexts = associationContexts
            self.fields = fields
        }
    }
}
