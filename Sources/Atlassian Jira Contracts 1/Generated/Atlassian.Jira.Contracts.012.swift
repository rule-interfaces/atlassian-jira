public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.App.Field {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Value: Value.Interface, Sendable {
        public protocol Interface {
            func update(
                _ query: AtlassianJiraContracts1.App.Field.Value.Request.UpdateQuery2,
                _ request: AtlassianJiraContracts1.App.Field.Value.Request.UpdateQuery
            ) async throws(Atlassian.Jira.Failure)
            func update(
                fieldIdOrKey: String,
                _ query: AtlassianJiraContracts1.App.Field.Value.Request.UpdateFieldIdOrKeyQuery,
                _ request: AtlassianJiraContracts1.App.Field.Value.Request.UpdateFieldIdOrKey
            ) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.App.Field.Value: HTTP.Interface {}

extension AtlassianJiraContracts1.App.Field.Value.UpdateQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/app/field/value"
        HTTP.Query.form(AtlassianJiraContracts1.App.Field.Value.Request.UpdateQuery2.self)
        HTTP.Body.json(AtlassianJiraContracts1.App.Field.Value.Request.UpdateQuery.self)
    }
}

extension AtlassianJiraContracts1.App.Field.Value.UpdateFieldIdOrKey: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/app/field"
        \.fieldIdOrKey
        "value"
        HTTP.Query.form(AtlassianJiraContracts1.App.Field.Value.Request.UpdateFieldIdOrKeyQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.App.Field.Value.Request.UpdateFieldIdOrKey.self)
    }
}

extension AtlassianJiraContracts1.App.Field.Value {
    public enum Request {}
}

extension AtlassianJiraContracts1.App.Field.Value.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery2: Hashable, Sendable, Form.Coded {
        @Named("generateChangelog")
        public var generateChangelog: Bool?
        @Named("generateAppEvents")
        public var generateAppEvents: Bool?

        public init(generateChangelog: Bool? = nil, generateAppEvents: Bool? = nil) {
            self.generateChangelog = generateChangelog
            self.generateAppEvents = generateAppEvents
        }
    }
}

extension AtlassianJiraContracts1.App.Field.Value.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateQuery: Hashable, Sendable, JSON.Coded {
        public var updates: [Atlassian.Jira.MultipleCustomFieldValuesUpdate]?

        public init(updates: [Atlassian.Jira.MultipleCustomFieldValuesUpdate]? = nil) {
            self.updates = updates
        }
    }
}

extension AtlassianJiraContracts1.App.Field.Value.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateFieldIdOrKeyQuery: Hashable, Sendable, Form.Coded {
        @Named("generateChangelog")
        public var generateChangelog: Bool?
        @Named("generateAppEvents")
        public var generateAppEvents: Bool?

        public init(generateChangelog: Bool? = nil, generateAppEvents: Bool? = nil) {
            self.generateChangelog = generateChangelog
            self.generateAppEvents = generateAppEvents
        }
    }
}

extension AtlassianJiraContracts1.App.Field.Value.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFieldIdOrKey: Hashable, Sendable, JSON.Coded {
        public var updates: [Atlassian.Jira.CustomFieldValueUpdate]?

        public init(updates: [Atlassian.Jira.CustomFieldValueUpdate]? = nil) {
            self.updates = updates
        }
    }
}
