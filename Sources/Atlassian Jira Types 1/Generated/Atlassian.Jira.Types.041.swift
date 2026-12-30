public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldOptionUpdate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var disabled: Bool?
        public var value: String?

        public init(id: String, disabled: Bool? = nil, value: String? = nil) {
            self.id = id
            self.disabled = disabled
            self.value = value
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldUpdatedContextOptionsList: Hashable, Sendable, JSON.Coded {
        public var options: [Atlassian.Jira.CustomFieldOptionUpdate]?

        public init(options: [Atlassian.Jira.CustomFieldOptionUpdate]? = nil) {
            self.options = options
        }
    }
}
