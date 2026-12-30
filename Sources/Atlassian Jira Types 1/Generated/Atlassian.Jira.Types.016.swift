public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataClassificationLevels: Hashable, Sendable, JSON.Coded {
        public var classifications: [Atlassian.Jira.DataClassificationTag]?

        public init(classifications: [Atlassian.Jira.DataClassificationTag]? = nil) {
            self.classifications = classifications
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityProperty: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: JSON?

        public init(key: String? = nil, value: JSON? = nil) {
            self.key = key
            self.value = value
        }
    }
}
