import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationProperty: Hashable, Sendable, JSON.Coded {
        @Named("allowedValues")
        public var allowedValues: [String]?
        @Named("defaultValue")
        public var defaultValue: String?
        public var desc: String?
        public var example: String?
        public var id: String?
        public var key: String?
        public var name: String?
        public var type: String?
        public var value: String?

        public init(
            allowedValues: [String]? = nil,
            defaultValue: String? = nil,
            desc: String? = nil,
            example: String? = nil,
            id: String? = nil,
            key: String? = nil,
            name: String? = nil,
            type: String? = nil,
            value: String? = nil
        ) {
            self.allowedValues = allowedValues
            self.defaultValue = defaultValue
            self.desc = desc
            self.example = example
            self.id = id
            self.key = key
            self.name = name
            self.type = type
            self.value = value
        }
    }
}
