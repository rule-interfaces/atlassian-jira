import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkContextualConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("customFieldId")
        public var customFieldId: String
        @Named("fieldContextId")
        public var fieldContextId: String
        public var id: String
        public var configuration: JSON?
        public var schema: JSON?

        public init(customFieldId: String, fieldContextId: String, id: String, configuration: JSON? = nil, schema: JSON? = nil) {
            self.customFieldId = customFieldId
            self.fieldContextId = fieldContextId
            self.id = id
            self.configuration = configuration
            self.schema = schema
        }
    }
}
