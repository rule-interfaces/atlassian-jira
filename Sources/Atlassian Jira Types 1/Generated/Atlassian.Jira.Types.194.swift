import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueSingleVersionPicker: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        public var type: String
        @Named("versionId")
        public var versionId: String
        @Named("versionOrder")
        public var versionOrder: String?

        public init(contextId: String, type: String, versionId: String, versionOrder: String? = nil) {
            self.contextId = contextId
            self.type = type
            self.versionId = versionId
            self.versionOrder = versionOrder
        }
    }
}
