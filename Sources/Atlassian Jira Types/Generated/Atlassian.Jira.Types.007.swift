public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetToSourcesMapping: Hashable, Sendable, JSON.Coded {
        @Named("inferClassificationDefaults")
        public var inferClassificationDefaults: Bool
        @Named("inferFieldDefaults")
        public var inferFieldDefaults: Bool
        @Named("inferStatusDefaults")
        public var inferStatusDefaults: Bool
        @Named("inferSubtaskTypeDefault")
        public var inferSubtaskTypeDefault: Bool
        @Named("issueIdsOrKeys")
        public var issueIdsOrKeys: [String]
        @Named("targetClassification")
        public var targetClassification: [Atlassian.Jira.TargetClassification?]?
        @Named("targetMandatoryFields")
        public var targetMandatoryFields: [Atlassian.Jira.TargetMandatoryFields?]?
        @Named("targetStatus")
        public var targetStatus: [Atlassian.Jira.TargetStatus?]?

        public init(
            inferClassificationDefaults: Bool,
            inferFieldDefaults: Bool,
            inferStatusDefaults: Bool,
            inferSubtaskTypeDefault: Bool,
            issueIdsOrKeys: [String],
            targetClassification: [Atlassian.Jira.TargetClassification?]? = nil,
            targetMandatoryFields: [Atlassian.Jira.TargetMandatoryFields?]? = nil,
            targetStatus: [Atlassian.Jira.TargetStatus?]? = nil
        ) {
            self.inferClassificationDefaults = inferClassificationDefaults
            self.inferFieldDefaults = inferFieldDefaults
            self.inferStatusDefaults = inferStatusDefaults
            self.inferSubtaskTypeDefault = inferSubtaskTypeDefault
            self.issueIdsOrKeys = issueIdsOrKeys
            self.targetClassification = targetClassification
            self.targetMandatoryFields = targetMandatoryFields
            self.targetStatus = targetStatus
        }
    }
}
