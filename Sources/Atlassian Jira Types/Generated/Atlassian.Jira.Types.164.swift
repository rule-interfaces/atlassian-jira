public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusProjectUsageDTO: Hashable, Sendable, JSON.Coded {
        public var projects: Atlassian.Jira.StatusProjectUsagePage?
        @Named("statusId")
        public var statusId: String?

        public init(projects: Atlassian.Jira.StatusProjectUsagePage? = nil, statusId: String? = nil) {
            self.projects = projects
            self.statusId = statusId
        }
    }
}
