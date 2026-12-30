import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectType: Hashable, Sendable, JSON.Coded {
        public var color: String?
        @Named("descriptionI18nKey")
        public var descriptionI18nKey: String?
        @Named("formattedKey")
        public var formattedKey: String?
        public var icon: String?
        public var key: String?

        public init(color: String? = nil, descriptionI18nKey: String? = nil, formattedKey: String? = nil, icon: String? = nil, key: String? = nil) {
            self.color = color
            self.descriptionI18nKey = descriptionI18nKey
            self.formattedKey = formattedKey
            self.icon = icon
            self.key = key
        }
    }
}
