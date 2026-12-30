public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiModificationIdentifiers: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var `self`: String

        public init(id: String, self _self: String) {
            self.id = id
            self.`self` = _self
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Avatars: Hashable, Sendable, JSON.Coded {
        public var custom: [Atlassian.Jira.Avatar]?
        public var system: [Atlassian.Jira.Avatar]?

        public init(custom: [Atlassian.Jira.Avatar]? = nil, system: [Atlassian.Jira.Avatar]? = nil) {
            self.custom = custom
            self.system = system
        }
    }
}
