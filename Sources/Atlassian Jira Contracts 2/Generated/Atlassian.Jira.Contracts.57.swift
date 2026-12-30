public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issues.Archive {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts2.Issues.Archive.Export.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ExportArchivedIssuesTaskProgressResponse
        }
    }
}

extension AtlassianJiraContracts2.Issues.Archive.Export: HTTP.Interface {}

extension AtlassianJiraContracts2.Issues.Archive.Export.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issues/archive/export"
        HTTP.Body.json(AtlassianJiraContracts2.Issues.Archive.Export.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Issues.Archive.Export {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Issues.Archive.Export.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("archivedBy")
        public var archivedBy: [String]?
        @Named("archivedDateRange")
        public var archivedDateRange: Atlassian.Jira.DateRangeFilterRequest?
        @Named("issueTypes")
        public var issueTypes: [String]?
        public var projects: [String]?
        public var reporters: [String]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            archivedBy: [String]? = nil,
            archivedDateRange: Atlassian.Jira.DateRangeFilterRequest? = nil,
            issueTypes: [String]? = nil,
            projects: [String]? = nil,
            reporters: [String]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.archivedBy = archivedBy
            self.archivedDateRange = archivedDateRange
            self.issueTypes = issueTypes
            self.projects = projects
            self.reporters = reporters
            self.additional = additional
        }
    }
}
