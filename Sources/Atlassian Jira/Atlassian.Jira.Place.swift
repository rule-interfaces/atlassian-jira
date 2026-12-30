public import Atlassian_Jira_Types_1

extension Atlassian.Jira {
    @frozen public enum Place: Hashable, Sendable {
        case site(String)
        case cloud(id: String)
    }
}

extension Atlassian.Jira.Place {
    public var address: String {
        switch self {
        case .site(let name): "https://\(name).atlassian.net"
        case .cloud(let id): "https://api.atlassian.com/ex/jira/\(id)"
        }
    }
}
