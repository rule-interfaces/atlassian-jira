public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkChangelogResponse: Hashable, Sendable, JSON.Coded {
        @Named("issueChangeLogs")
        public var issueChangeLogs: [Atlassian.Jira.IssueChangeLog]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(issueChangeLogs: [Atlassian.Jira.IssueChangeLog]? = nil, nextPageToken: String? = nil) {
            self.issueChangeLogs = issueChangeLogs
            self.nextPageToken = nextPageToken
        }
    }
}
