public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issue.Changelog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                issueIdOrKey: String,
                _ request: AtlassianJiraContracts2.Issue.Changelog.List.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfChangelogs
        }
    }
}

extension AtlassianJiraContracts2.Issue.Changelog.List: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Changelog.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "changelog/list"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Changelog.List.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts2.Issue.Changelog.List {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Issue.Changelog.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("changelogIds")
        public var changelogIds: [Int64]

        public init(changelogIds: [Int64]) {
            self.changelogIds = changelogIds
        }
    }
}
