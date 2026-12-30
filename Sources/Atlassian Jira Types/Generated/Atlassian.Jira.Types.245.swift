public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSessionPendingInteraction: Hashable, Sendable, JSON.Coded {
        @Named("actionName")
        public var actionName: String?
        @Named("canSkip")
        public var canSkip: Bool?
        @Named("invocationId")
        public var invocationId: String?
        @Named("messageId")
        public var messageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("modelSelection")
        public var modelSelection: Atlassian.Jira.AgentSessionModelSelection?
        public var prompt: String?
        public var questions: [Atlassian.Jira.AgentSessionPendingQuestion]?
        public var repositories: [Atlassian.Jira.AgentSessionRepositoryChoice?]?
        @Named("supportedInMcp")
        public var supportedInMcp: Bool?
        @Named("supportedRepositoryHosts")
        public var supportedRepositoryHosts: [String]?
        @Named("surfaceId")
        public var surfaceId: String?
        public var type: Atlassian.Jira.AgentSessionPendingInteraction.TypeValue?

        public init(
            actionName: String? = nil,
            canSkip: Bool? = nil,
            invocationId: String? = nil,
            messageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            modelSelection: Atlassian.Jira.AgentSessionModelSelection? = nil,
            prompt: String? = nil,
            questions: [Atlassian.Jira.AgentSessionPendingQuestion]? = nil,
            repositories: [Atlassian.Jira.AgentSessionRepositoryChoice?]? = nil,
            supportedInMcp: Bool? = nil,
            supportedRepositoryHosts: [String]? = nil,
            surfaceId: String? = nil,
            type: Atlassian.Jira.AgentSessionPendingInteraction.TypeValue? = nil
        ) {
            self.actionName = actionName
            self.canSkip = canSkip
            self.invocationId = invocationId
            self.messageId = messageId
            self.modelSelection = modelSelection
            self.prompt = prompt
            self.questions = questions
            self.repositories = repositories
            self.supportedInMcp = supportedInMcp
            self.supportedRepositoryHosts = supportedRepositoryHosts
            self.surfaceId = surfaceId
            self.type = type
        }
    }
}

extension Atlassian.Jira.AgentSessionPendingInteraction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REPOSITORY_CHOICE": .repositoryChoice
            case "QUESTION_SET": .questionSet
            case "A2UI_ACTION": .a2uiAction
            case "UNSUPPORTED": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .repositoryChoice: "REPOSITORY_CHOICE"
        case .questionSet: "QUESTION_SET"
        case .a2uiAction: "A2UI_ACTION"
        case .unsupported: "UNSUPPORTED"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.AgentSessionPendingInteraction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repositoryChoice
        case questionSet
        case a2uiAction
        case unsupported
        case other(String)
    }
}
