public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLinkTypes: Hashable, Sendable, JSON.Coded {
        @Named("issueLinkTypes")
        public var issueLinkTypes: [Atlassian.Jira.IssueLinkType]?

        public init(issueLinkTypes: [Atlassian.Jira.IssueLinkType]? = nil) {
            self.issueLinkTypes = issueLinkTypes
        }
    }
}
