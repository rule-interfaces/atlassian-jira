public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Changelog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulkfetch: Bulkfetch.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AtlassianJiraContracts1.Changelog.Bulkfetch.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkChangelogResponse
        }
    }
}

extension AtlassianJiraContracts1.Changelog.Bulkfetch: HTTP.Interface {}

extension AtlassianJiraContracts1.Changelog.Bulkfetch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/changelog/bulkfetch"
        HTTP.Body.json(AtlassianJiraContracts1.Changelog.Bulkfetch.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Changelog.Bulkfetch {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Changelog.Bulkfetch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("issueIdsOrKeys")
        public var issueIdsOrKeys: [String]
        @Named("fieldIds")
        public var fieldIds: [String]?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(issueIdsOrKeys: [String], fieldIds: [String]? = nil, maxResults: Int32? = nil, nextPageToken: String? = nil) {
            self.issueIdsOrKeys = issueIdsOrKeys
            self.fieldIds = fieldIds
            self.maxResults = maxResults
            self.nextPageToken = nextPageToken
        }
    }
}
