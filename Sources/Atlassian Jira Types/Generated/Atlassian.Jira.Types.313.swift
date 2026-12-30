public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenPayload: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var pcri: String?
        public var tabs: [Atlassian.Jira.TabPayload]?

        public init(description: String? = nil, name: String? = nil, pcri: String? = nil, tabs: [Atlassian.Jira.TabPayload]? = nil) {
            self.description = description
            self.name = name
            self.pcri = pcri
            self.tabs = tabs
        }
    }
}
