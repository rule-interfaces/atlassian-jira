import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonType: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var configuration: [String: JSON]?
        public var custom: String?
        @Named("customId")
        public var customId: Int64?
        public var items: String?
        public var system: String?

        public init(type: String, configuration: [String: JSON]? = nil, custom: String? = nil, customId: Int64? = nil, items: String? = nil, system: String? = nil) {
            self.type = type
            self.configuration = configuration
            self.custom = custom
            self.customId = customId
            self.items = items
            self.system = system
        }
    }
}
