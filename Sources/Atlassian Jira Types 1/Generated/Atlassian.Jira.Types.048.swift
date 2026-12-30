import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldConfiguration: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Int64
        public var name: String
        @Named("isDefault")
        public var isDefault: Bool?

        public init(description: String, id: Int64, name: String, isDefault: Bool? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.isDefault = isDefault
        }
    }
}
