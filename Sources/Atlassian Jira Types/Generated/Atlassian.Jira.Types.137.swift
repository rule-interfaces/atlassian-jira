public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectAvatars: Hashable, Sendable, JSON.Coded {
        public var custom: [Atlassian.Jira.Avatar]?
        public var system: [Atlassian.Jira.Avatar]?

        public init(custom: [Atlassian.Jira.Avatar]? = nil, system: [Atlassian.Jira.Avatar]? = nil) {
            self.custom = custom
            self.system = system
        }
    }
}
