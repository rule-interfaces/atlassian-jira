public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NestedResponse: Hashable, Sendable, JSON.Coded {
        @Named("errorCollection")
        public var errorCollection: Atlassian.Jira.ErrorCollection?
        public var status: Int32?
        @Named("warningCollection")
        public var warningCollection: Atlassian.Jira.WarningCollection?

        public init(errorCollection: Atlassian.Jira.ErrorCollection? = nil, status: Int32? = nil, warningCollection: Atlassian.Jira.WarningCollection? = nil) {
            self.errorCollection = errorCollection
            self.status = status
            self.warningCollection = warningCollection
        }
    }
}
