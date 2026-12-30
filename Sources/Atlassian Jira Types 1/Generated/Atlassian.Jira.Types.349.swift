import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoardFeaturePayload: Hashable, Sendable, JSON.Coded {
        @Named("featureKey")
        public var featureKey: Atlassian.Jira.BoardFeaturePayload.FeatureKey?
        public var state: Bool?

        public init(featureKey: Atlassian.Jira.BoardFeaturePayload.FeatureKey? = nil, state: Bool? = nil) {
            self.featureKey = featureKey
            self.state = state
        }
    }
}

extension Atlassian.Jira.BoardFeaturePayload.FeatureKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ESTIMATION": .estimation
            case "SPRINTS": .sprints
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .estimation: "ESTIMATION"
        case .sprints: "SPRINTS"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.BoardFeaturePayload {
    public enum FeatureKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case estimation
        case sprints
        case other(String)
    }
}
