public import Atlassian_Jira

extension Atlassian.Jira.API {
    public enum Laws {}
}

extension Atlassian.Jira.API.Laws {
    public static func reads(_ call: Atlassian.Jira.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Atlassian.Jira.API.router)
    }
}
