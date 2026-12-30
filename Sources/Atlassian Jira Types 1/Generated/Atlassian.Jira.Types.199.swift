import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueForgeDateTimeField: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        public var type: String
        @Named("dateTime")
        public var dateTime: String?
        @Named("useCurrent")
        public var useCurrent: Bool?

        public init(contextId: String, type: String, dateTime: String? = nil, useCurrent: Bool? = nil) {
            self.contextId = contextId
            self.type = type
            self.dateTime = dateTime
            self.useCurrent = useCurrent
        }
    }
}
