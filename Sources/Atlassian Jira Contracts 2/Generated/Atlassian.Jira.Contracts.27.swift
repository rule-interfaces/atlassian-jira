public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulkfetch: Bulkfetch.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts2.Issue.Bulkfetch.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkIssueResults
        }
    }
}

extension AtlassianJiraContracts2.Issue.Bulkfetch: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Bulkfetch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue/bulkfetch"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Bulkfetch.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Issue.Bulkfetch {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Issue.Bulkfetch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("issueIdsOrKeys")
        public var issueIdsOrKeys: [String]
        public var expand: [String]?
        public var fields: [String]?
        @Named("fieldsByKeys")
        public var fieldsByKeys: Bool?
        public var properties: [String]?

        public init(issueIdsOrKeys: [String], expand: [String]? = nil, fields: [String]? = nil, fieldsByKeys: Bool? = nil, properties: [String]? = nil) {
            self.issueIdsOrKeys = issueIdsOrKeys
            self.expand = expand
            self.fields = fields
            self.fieldsByKeys = fieldsByKeys
            self.properties = properties
        }
    }
}
