import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoardFeaturesPayload: Hashable, Sendable, JSON.Coded {
        @Named("boardFeatures")
        public var boardFeatures: [String: [Atlassian.Jira.BoardFeaturePayload]]?

        public init(boardFeatures: [String: [Atlassian.Jira.BoardFeaturePayload]]? = nil) {
            self.boardFeatures = boardFeatures
        }
    }
}
