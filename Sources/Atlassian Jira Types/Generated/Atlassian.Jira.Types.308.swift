public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkGroup: Hashable, Sendable, JSON.Coded {
        public var groups: [Atlassian.Jira.LinkGroup]?
        public var header: Atlassian.Jira.SimpleLink?
        public var id: String?
        public var links: [Atlassian.Jira.SimpleLink]?
        @Named("styleClass")
        public var styleClass: String?
        public var weight: Int32?

        public init(
            groups: [Atlassian.Jira.LinkGroup]? = nil,
            header: Atlassian.Jira.SimpleLink? = nil,
            id: String? = nil,
            links: [Atlassian.Jira.SimpleLink]? = nil,
            styleClass: String? = nil,
            weight: Int32? = nil
        ) {
            self.groups = groups
            self.header = header
            self.id = id
            self.links = links
            self.styleClass = styleClass
            self.weight = weight
        }
    }
}
