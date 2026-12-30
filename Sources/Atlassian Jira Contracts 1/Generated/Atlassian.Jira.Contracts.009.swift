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

extension AtlassianJiraContracts1.App.Field.Context.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: AtlassianJiraContracts1.App.Field.Context.Configuration.List.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts1.App.Field.Context.Configuration.List.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkContextualConfigurationPage
        }
    }
}

extension AtlassianJiraContracts1.App.Field.Context.Configuration.List: HTTP.Interface {}

extension AtlassianJiraContracts1.App.Field.Context.Configuration.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/app/field/context/configuration/list"
        HTTP.Query.form(AtlassianJiraContracts1.App.Field.Context.Configuration.List.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.App.Field.Context.Configuration.List.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.App.Field.Context.Configuration.List {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.App.Field.Context.Configuration.List.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var id: [Int64]?
        @Named("fieldContextId")
        public var fieldContextId: [Int64]?
        @Named("issueId")
        public var issueId: Int64?
        @Named("projectKeyOrId")
        public var projectKeyOrId: String?
        @Named("issueTypeId")
        public var issueTypeId: String?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(
            id: [Int64]? = nil,
            fieldContextId: [Int64]? = nil,
            issueId: Int64? = nil,
            projectKeyOrId: String? = nil,
            issueTypeId: String? = nil,
            startAt: Int64? = nil,
            maxResults: Int32? = nil
        ) {
            self.id = id
            self.fieldContextId = fieldContextId
            self.issueId = issueId
            self.projectKeyOrId = projectKeyOrId
            self.issueTypeId = issueTypeId
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.App.Field.Context.Configuration.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("fieldIdsOrKeys")
        public var fieldIdsOrKeys: [String]

        public init(fieldIdsOrKeys: [String]) {
            self.fieldIdsOrKeys = fieldIdsOrKeys
        }
    }
}
