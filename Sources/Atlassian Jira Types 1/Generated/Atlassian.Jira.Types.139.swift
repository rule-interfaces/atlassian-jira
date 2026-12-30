import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityPropertyDetails: Hashable, Sendable, JSON.Coded {
        @Named("entityId")
        public var entityId: Double
        public var key: String
        public var value: String

        public init(entityId: Double, key: String, value: String) {
            self.entityId = entityId
            self.key = key
            self.value = value
        }
    }
}
