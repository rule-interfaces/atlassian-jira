public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryMetadata: Hashable, Sendable, JSON.Coded {
        @Named("activityDescription")
        public var activityDescription: String?
        @Named("activityDescriptionKey")
        public var activityDescriptionKey: String?
        public var actor: Atlassian.Jira.HistoryMetadataParticipant?
        public var cause: Atlassian.Jira.HistoryMetadataParticipant?
        public var description: String?
        @Named("descriptionKey")
        public var descriptionKey: String?
        @Named("emailDescription")
        public var emailDescription: String?
        @Named("emailDescriptionKey")
        public var emailDescriptionKey: String?
        @Named("extraData")
        public var extraData: [String: String]?
        public var generator: Atlassian.Jira.HistoryMetadataParticipant?
        public var type: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            activityDescription: String? = nil,
            activityDescriptionKey: String? = nil,
            actor: Atlassian.Jira.HistoryMetadataParticipant? = nil,
            cause: Atlassian.Jira.HistoryMetadataParticipant? = nil,
            description: String? = nil,
            descriptionKey: String? = nil,
            emailDescription: String? = nil,
            emailDescriptionKey: String? = nil,
            extraData: [String: String]? = nil,
            generator: Atlassian.Jira.HistoryMetadataParticipant? = nil,
            type: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.activityDescription = activityDescription
            self.activityDescriptionKey = activityDescriptionKey
            self.actor = actor
            self.cause = cause
            self.description = description
            self.descriptionKey = descriptionKey
            self.emailDescription = emailDescription
            self.emailDescriptionKey = emailDescriptionKey
            self.extraData = extraData
            self.generator = generator
            self.type = type
            self.additional = additional
        }
    }
}
