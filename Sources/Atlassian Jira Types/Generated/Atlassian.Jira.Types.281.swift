public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiModificationDetails: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var `self`: String
        public var contexts: [Atlassian.Jira.UiModificationContextDetails]?
        public var data: String?
        public var description: String?

        public init(id: String, name: String, self _self: String, contexts: [Atlassian.Jira.UiModificationContextDetails]? = nil, data: String? = nil, description: String? = nil) {
            self.id = id
            self.name = name
            self.`self` = _self
            self.contexts = contexts
            self.data = data
            self.description = description
        }
    }
}
