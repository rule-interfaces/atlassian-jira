import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextualConfiguration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var configuration: JSON?
        @Named("fieldContextId")
        public var fieldContextId: String?
        public var schema: JSON?

        public init(id: String, configuration: JSON? = nil, fieldContextId: String? = nil, schema: JSON? = nil) {
            self.id = id
            self.configuration = configuration
            self.fieldContextId = fieldContextId
            self.schema = schema
        }
    }
}
