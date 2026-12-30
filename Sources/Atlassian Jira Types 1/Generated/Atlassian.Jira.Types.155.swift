import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataClassificationTag: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: String
        public var color: String?
        public var description: String?
        public var guideline: String?
        @Named("guidelineADF")
        public var guidelineAdf: String?
        public var name: String?
        public var rank: Int32?

        public init(id: String, status: String, color: String? = nil, description: String? = nil, guideline: String? = nil, guidelineAdf: String? = nil, name: String? = nil, rank: Int32? = nil) {
            self.id = id
            self.status = status
            self.color = color
            self.description = description
            self.guideline = guideline
            self.guidelineAdf = guidelineAdf
            self.name = name
            self.rank = rank
        }
    }
}
