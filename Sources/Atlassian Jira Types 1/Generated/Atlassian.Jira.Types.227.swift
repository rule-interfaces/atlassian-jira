import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryMetadataParticipant: Hashable, Sendable, JSON.Coded {
        @Named("avatarUrl")
        public var avatarUrl: String?
        @Named("displayName")
        public var displayName: String?
        @Named("displayNameKey")
        public var displayNameKey: String?
        public var id: String?
        public var type: String?
        public var url: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(avatarUrl: String? = nil, displayName: String? = nil, displayNameKey: String? = nil, id: String? = nil, type: String? = nil, url: String? = nil, additional: [String: JSON] = [:]) {
            self.avatarUrl = avatarUrl
            self.displayName = displayName
            self.displayNameKey = displayNameKey
            self.id = id
            self.type = type
            self.url = url
            self.additional = additional
        }
    }
}
