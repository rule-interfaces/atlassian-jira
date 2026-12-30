import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueMultipleVersionPicker: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        public var type: String
        @Named("versionIds")
        public var versionIds: [String]
        @Named("versionOrder")
        public var versionOrder: String?

        public init(contextId: String, type: String, versionIds: [String], versionOrder: String? = nil) {
            self.contextId = contextId
            self.type = type
            self.versionIds = versionIds
            self.versionOrder = versionOrder
        }
    }
}
