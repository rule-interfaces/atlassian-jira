import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableDashboardGadget: Hashable, Sendable, JSON.Coded {
        public var title: String
        @Named("moduleKey")
        public var moduleKey: String?
        public var uri: String?

        public init(title: String, moduleKey: String? = nil, uri: String? = nil) {
            self.title = title
            self.moduleKey = moduleKey
            self.uri = uri
        }
    }
}
