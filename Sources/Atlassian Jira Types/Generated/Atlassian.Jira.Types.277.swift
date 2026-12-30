public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchWarning: Hashable, Sendable, JSON.Coded {
        public var details: Atlassian.Jira.SearchWarningLimitDetails?
        public var message: String?
        public var type: String?

        public init(details: Atlassian.Jira.SearchWarningLimitDetails? = nil, message: String? = nil, type: String? = nil) {
            self.details = details
            self.message = message
            self.type = type
        }
    }
}
