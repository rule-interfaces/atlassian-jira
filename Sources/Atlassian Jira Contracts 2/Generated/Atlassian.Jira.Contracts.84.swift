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

extension AtlassianJiraContracts2.Jql.Function {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Computation: Computation.Interface, Sendable {
        public protocol Interface {
            var search: AtlassianJiraContracts2.Jql.Function.Computation.Search { get }
            func list(_ query: AtlassianJiraContracts2.Jql.Function.Computation.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JqlFunctionPrecomputationPage
            func update(
                _ query: AtlassianJiraContracts2.Jql.Function.Computation.Request.UpdateQuery,
                _ request: AtlassianJiraContracts2.Jql.Function.Computation.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.JqlFunctionPrecomputationUpdateResponse?>
        }
    }
}

extension AtlassianJiraContracts2.Jql.Function.Computation: HTTP.Interface {}

extension AtlassianJiraContracts2.Jql.Function.Computation.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/jql/function/computation"
        HTTP.Query.form(AtlassianJiraContracts2.Jql.Function.Computation.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Jql.Function.Computation.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/jql/function/computation"
        HTTP.Query.form(AtlassianJiraContracts2.Jql.Function.Computation.Request.UpdateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Jql.Function.Computation.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Atlassian.Jira.JqlFunctionPrecomputationUpdateResponse.Codec>>>, Atlassian.Jira.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Atlassian.Jira.JqlFunctionPrecomputationUpdateResponse.coder))), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Jql.Function.Computation {
    public enum Request {}
}

extension AtlassianJiraContracts2.Jql.Function.Computation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("functionKey")
        public var functionKey: [String]?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("orderBy")
        public var orderBy: String?

        public init(functionKey: [String]? = nil, startAt: Int64? = nil, maxResults: Int32? = nil, orderBy: String? = nil) {
            self.functionKey = functionKey
            self.startAt = startAt
            self.maxResults = maxResults
            self.orderBy = orderBy
        }
    }
}

extension AtlassianJiraContracts2.Jql.Function.Computation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("skipNotFoundPrecomputations")
        public var skipNotFoundPrecomputations: Bool?

        public init(skipNotFoundPrecomputations: Bool? = nil) {
            self.skipNotFoundPrecomputations = skipNotFoundPrecomputations
        }
    }
}

extension AtlassianJiraContracts2.Jql.Function.Computation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var values: [Atlassian.Jira.JqlFunctionPrecomputationUpdate]?

        public init(values: [Atlassian.Jira.JqlFunctionPrecomputationUpdate]? = nil) {
            self.values = values
        }
    }
}
