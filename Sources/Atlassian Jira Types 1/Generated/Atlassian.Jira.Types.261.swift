import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectLandingPageInfo: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]?
        @Named("boardId")
        public var boardId: Int64?
        @Named("boardName")
        public var boardName: String?
        @Named("projectKey")
        public var projectKey: String?
        @Named("projectType")
        public var projectType: String?
        @Named("queueCategory")
        public var queueCategory: String?
        @Named("queueId")
        public var queueId: Int64?
        @Named("queueName")
        public var queueName: String?
        @Named("simpleBoard")
        public var simpleBoard: Bool?
        public var simplified: Bool?
        public var url: String?

        public init(
            attributes: [String: String]? = nil,
            boardId: Int64? = nil,
            boardName: String? = nil,
            projectKey: String? = nil,
            projectType: String? = nil,
            queueCategory: String? = nil,
            queueId: Int64? = nil,
            queueName: String? = nil,
            simpleBoard: Bool? = nil,
            simplified: Bool? = nil,
            url: String? = nil
        ) {
            self.attributes = attributes
            self.boardId = boardId
            self.boardName = boardName
            self.projectKey = projectKey
            self.projectType = projectType
            self.queueCategory = queueCategory
            self.queueId = queueId
            self.queueName = queueName
            self.simpleBoard = simpleBoard
            self.simplified = simplified
            self.url = url
        }
    }
}
