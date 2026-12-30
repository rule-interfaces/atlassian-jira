import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Field: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var schema: Atlassian.Jira.JsonType
        @Named("contextsCount")
        public var contextsCount: Int64?
        public var description: String?
        @Named("isLocked")
        public var isLocked: Bool?
        @Named("isUnscreenable")
        public var isUnscreenable: Bool?
        public var key: String?
        @Named("lastUsed")
        public var lastUsed: Atlassian.Jira.FieldLastUsed?
        @Named("projectsCount")
        public var projectsCount: Int64?
        @Named("screensCount")
        public var screensCount: Int64?
        @Named("searcherKey")
        public var searcherKey: String?
        @Named("stableId")
        public var stableId: String?
        @Named("translatedDescription")
        public var translatedDescription: String?
        @Named("translatedName")
        public var translatedName: String?
        @Named("typeDisplayName")
        public var typeDisplayName: String?

        public init(
            id: String,
            name: String,
            schema: Atlassian.Jira.JsonType,
            contextsCount: Int64? = nil,
            description: String? = nil,
            isLocked: Bool? = nil,
            isUnscreenable: Bool? = nil,
            key: String? = nil,
            lastUsed: Atlassian.Jira.FieldLastUsed? = nil,
            projectsCount: Int64? = nil,
            screensCount: Int64? = nil,
            searcherKey: String? = nil,
            stableId: String? = nil,
            translatedDescription: String? = nil,
            translatedName: String? = nil,
            typeDisplayName: String? = nil
        ) {
            self.id = id
            self.name = name
            self.schema = schema
            self.contextsCount = contextsCount
            self.description = description
            self.isLocked = isLocked
            self.isUnscreenable = isUnscreenable
            self.key = key
            self.lastUsed = lastUsed
            self.projectsCount = projectsCount
            self.screensCount = screensCount
            self.searcherKey = searcherKey
            self.stableId = stableId
            self.translatedDescription = translatedDescription
            self.translatedName = translatedName
            self.typeDisplayName = typeDisplayName
        }
    }
}
