public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemAvatars: Hashable, Sendable, JSON.Coded {
        public var system: [Atlassian.Jira.Avatar]?

        public init(system: [Atlassian.Jira.Avatar]? = nil) {
            self.system = system
        }
    }
}
