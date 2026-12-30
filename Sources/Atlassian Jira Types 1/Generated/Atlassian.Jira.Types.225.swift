import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldMetadata: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var required: Bool
        @Named("allowedValues")
        public var allowedValues: [JSON]?
        @Named("autoCompleteUrl")
        public var autoCompleteUrl: String?
        public var configuration: [String: JSON]?
        @Named("defaultValue")
        public var defaultValue: JSON?
        @Named("hasDefaultValue")
        public var hasDefaultValue: Bool?
        public var operations: [String]?
        public var schema: Atlassian.Jira.JsonType?

        public init(
            key: String,
            name: String,
            required: Bool,
            allowedValues: [JSON]? = nil,
            autoCompleteUrl: String? = nil,
            configuration: [String: JSON]? = nil,
            defaultValue: JSON? = nil,
            hasDefaultValue: Bool? = nil,
            operations: [String]? = nil,
            schema: Atlassian.Jira.JsonType? = nil
        ) {
            self.key = key
            self.name = name
            self.required = required
            self.allowedValues = allowedValues
            self.autoCompleteUrl = autoCompleteUrl
            self.configuration = configuration
            self.defaultValue = defaultValue
            self.hasDefaultValue = hasDefaultValue
            self.operations = operations
            self.schema = schema
        }
    }
}
