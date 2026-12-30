import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenSchemePayload: Hashable, Sendable, JSON.Coded {
        @Named("defaultScreen")
        public var defaultScreen: String?
        public var description: String?
        public var name: String?
        public var pcri: String?
        public var screens: [String: String]?

        public init(defaultScreen: String? = nil, description: String? = nil, name: String? = nil, pcri: String? = nil, screens: [String: String]? = nil) {
            self.defaultScreen = defaultScreen
            self.description = description
            self.name = name
            self.pcri = pcri
            self.screens = screens
        }
    }
}
