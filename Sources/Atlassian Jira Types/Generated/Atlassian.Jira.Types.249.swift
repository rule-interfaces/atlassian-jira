public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operations: Hashable, Sendable, JSON.Coded {
        @Named("linkGroups")
        public var linkGroups: [Atlassian.Jira.LinkGroup]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(linkGroups: [Atlassian.Jira.LinkGroup]? = nil, additional: [String: JSON] = [:]) {
            self.linkGroups = linkGroups
            self.additional = additional
        }
    }
}
