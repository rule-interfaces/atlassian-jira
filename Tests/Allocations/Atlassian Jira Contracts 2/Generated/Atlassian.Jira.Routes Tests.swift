#if (os(macOS) || os(Linux)) && !DEBUG
    import Atlassian_Jira_Contracts_2
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AtlassianJiraContracts2.Filter.DefaultShareScope.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.DefaultShareScope.Get.route) }
            Self.record("AtlassianJiraContracts2.Filter.DefaultShareScope.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.DefaultShareScope.Set.route) }
            Self.record("AtlassianJiraContracts2.Filter.Favourite.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Filter.Favourite.List.route) }
            Self.record("AtlassianJiraContracts2.Filter.Favourite.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Favourite.Set.route) }
            Self.record("AtlassianJiraContracts2.Filter.Favourite.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Favourite.Delete.route) }
            Self.record("AtlassianJiraContracts2.Filter.My.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Filter.My.List.route) }
            Self.record("AtlassianJiraContracts2.Filter.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Filter.Search.Run.route) }
            Self.record("AtlassianJiraContracts2.Filter.Columns.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Columns.List.route) }
            Self.record("AtlassianJiraContracts2.Filter.Columns.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Columns.Set.route) }
            Self.record("AtlassianJiraContracts2.Filter.Columns.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Columns.Delete.route) }
            Self.record("AtlassianJiraContracts2.Filter.Owner.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Owner.Update.route) }
            Self.record("AtlassianJiraContracts2.Filter.Permission.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Permission.List.route) }
            Self.record("AtlassianJiraContracts2.Filter.Permission.Add.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Permission.Add.route) }
            Self.record("AtlassianJiraContracts2.Filter.Permission.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Permission.Get.route) }
            Self.record("AtlassianJiraContracts2.Filter.Permission.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Permission.Delete.route) }
            Self.record("AtlassianJiraContracts2.Filter.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Filter.Create.route) }
            Self.record("AtlassianJiraContracts2.Filter.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Get.route) }
            Self.record("AtlassianJiraContracts2.Filter.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Filter.Update.route) }
            Self.record("AtlassianJiraContracts2.Filter.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Filter.Delete.route) }
            Self.record("AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async.Submit.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async.Submit.route) }
            Self.record("AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status.Read.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status.Read.route) }
            Self.record("AtlassianJiraContracts2.Group.Bulk.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Group.Bulk.List.route) }
            Self.record("AtlassianJiraContracts2.Group.Member.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Group.Member.List.route) }
            Self.record("AtlassianJiraContracts2.Group.User.Add.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Group.User.Add.route) }
            Self.record("AtlassianJiraContracts2.Group.User.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Group.User.Delete.route) }
            Self.record("AtlassianJiraContracts2.Group.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Group.Get.route) }
            Self.record("AtlassianJiraContracts2.Group.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Group.Create.route) }
            Self.record("AtlassianJiraContracts2.Group.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Group.Delete.route) }
            Self.record("AtlassianJiraContracts2.Groups.Picker.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Groups.Picker.Run.route) }
            Self.record("AtlassianJiraContracts2.Groupuserpicker.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Groupuserpicker.Get.route) }
            Self.record("AtlassianJiraContracts2.Instance.License.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Instance.License.Get.route) }
            Self.record("AtlassianJiraContracts2.InvalidJqlsAccessLog.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.InvalidJqlsAccessLog.List.route) }
            Self.record("AtlassianJiraContracts2.Issue.Archive.Matching.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Archive.Matching.route) }
            Self.record("AtlassianJiraContracts2.Issue.Archive.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Archive.Run.route) }
            Self.record("AtlassianJiraContracts2.Issue.Bulk.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Bulk.Create.route) }
            Self.record("AtlassianJiraContracts2.Issue.Bulkfetch.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Bulkfetch.Run.route) }
            Self.record("AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.ListProjectIdOrKeyQuery.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.ListProjectIdOrKeyQuery.route)
            }
            Self.record("AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.ListProjectIdOrKeyIssueTypeId.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.ListProjectIdOrKeyIssueTypeId.route)
            }
            Self.record("AtlassianJiraContracts2.Issue.Createmeta.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Createmeta.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Limit.Adf.Report.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Limit.Adf.Report.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Limit.Report.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Limit.Report.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Picker.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Picker.Run.route) }
            Self.record("AtlassianJiraContracts2.Issue.Properties.Multi.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Properties.Multi.Set.route) }
            Self.record("AtlassianJiraContracts2.Issue.Properties.SetRequest.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Properties.SetRequest.route) }
            Self.record("AtlassianJiraContracts2.Issue.Properties.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Properties.Update.route) }
            Self.record("AtlassianJiraContracts2.Issue.Properties.DeletePropertyKey.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Properties.DeletePropertyKey.route) }
            Self.record("AtlassianJiraContracts2.Issue.Properties.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Properties.List.route) }
            Self.record("AtlassianJiraContracts2.Issue.Properties.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Properties.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Properties.SetIssueIdOrKey.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Properties.SetIssueIdOrKey.route) }
            Self.record("AtlassianJiraContracts2.Issue.Properties.DeleteIssueIdOrKey.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Properties.DeleteIssueIdOrKey.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AtlassianJiraContracts2.Issue.Unarchive.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Unarchive.Run.route) }
            Self.record("AtlassianJiraContracts2.Issue.Watching.Check.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Watching.Check.route) }
            Self.record("AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories.Get.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories.Get.route)
            }
            Self.record("AtlassianJiraContracts2.Issue.Assignee.Set.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Assignee.Set.route) }
            Self.record("AtlassianJiraContracts2.Issue.Changelog.List.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Changelog.List.Run.route) }
            Self.record("AtlassianJiraContracts2.Issue.Changelog.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Changelog.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Comment.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Comment.List.route) }
            Self.record("AtlassianJiraContracts2.Issue.Comment.Add.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Comment.Add.route) }
            Self.record("AtlassianJiraContracts2.Issue.Comment.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Comment.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Comment.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Comment.Update.route) }
            Self.record("AtlassianJiraContracts2.Issue.Comment.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Comment.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issue.Editmeta.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Editmeta.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Remotelink.GetIssueIdOrKeyQuery.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Remotelink.GetIssueIdOrKeyQuery.route) }
            Self.record("AtlassianJiraContracts2.Issue.Remotelink.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Remotelink.Create.route) }
            Self.record("AtlassianJiraContracts2.Issue.Remotelink.DeleteIssueIdOrKeyQuery.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts2.Issue.Remotelink.DeleteIssueIdOrKeyQuery.route)
            }
            Self.record("AtlassianJiraContracts2.Issue.Remotelink.GetIssueIdOrKeyLinkId.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts2.Issue.Remotelink.GetIssueIdOrKeyLinkId.route)
            }
            Self.record("AtlassianJiraContracts2.Issue.Remotelink.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Remotelink.Update.route) }
            Self.record("AtlassianJiraContracts2.Issue.Remotelink.DeleteIssueIdOrKeyLinkId.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts2.Issue.Remotelink.DeleteIssueIdOrKeyLinkId.route)
            }
            Self.record("AtlassianJiraContracts2.Issue.Transitions.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Transitions.List.route) }
            Self.record("AtlassianJiraContracts2.Issue.Transitions.Perform.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Transitions.Perform.route) }
            Self.record("AtlassianJiraContracts2.Issue.Votes.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Votes.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Votes.Add.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Votes.Add.route) }
            Self.record("AtlassianJiraContracts2.Issue.Votes.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Votes.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issue.Watchers.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Watchers.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Watchers.Add.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Watchers.Add.route) }
            Self.record("AtlassianJiraContracts2.Issue.Watchers.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Watchers.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.Move.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.Move.Run.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.Properties.List.route", expected: 5) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.Properties.List.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.Properties.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.Properties.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.Properties.Set.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.Properties.Set.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.Properties.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.Properties.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.List.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.Add.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.Add.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.DeleteIssueIdOrKeyQuery.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.DeleteIssueIdOrKeyQuery.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.Update.route) }
            Self.record("AtlassianJiraContracts2.Issue.Worklog.DeleteIssueIdOrKeyWorklogId.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts2.Issue.Worklog.DeleteIssueIdOrKeyWorklogId.route)
            }
            Self.record("AtlassianJiraContracts2.Issue.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Create.route) }
            Self.record("AtlassianJiraContracts2.Issue.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Get.route) }
            Self.record("AtlassianJiraContracts2.Issue.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Update.route) }
            Self.record("AtlassianJiraContracts2.Issue.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issue.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issue.Attach.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Attach.route) }
            Self.record("AtlassianJiraContracts2.Issue.Notify.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issue.Notify.route) }
            Self.record("AtlassianJiraContracts2.IssueLink.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.IssueLink.Create.route) }
            Self.record("AtlassianJiraContracts2.IssueLink.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.IssueLink.Get.route) }
            Self.record("AtlassianJiraContracts2.IssueLink.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.IssueLink.Delete.route) }
            Self.record("AtlassianJiraContracts2.IssueLinkType.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.IssueLinkType.List.route) }
            Self.record("AtlassianJiraContracts2.IssueLinkType.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.IssueLinkType.Create.route) }
            Self.record("AtlassianJiraContracts2.IssueLinkType.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.IssueLinkType.Get.route) }
            Self.record("AtlassianJiraContracts2.IssueLinkType.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.IssueLinkType.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("AtlassianJiraContracts2.IssueLinkType.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.IssueLinkType.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issues.Archive.Export.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issues.Archive.Export.Run.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Level.Default.Set.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Level.Default.Set.route)
            }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.List.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.List.route)
            }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Update.route", expected: 5) {
                Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Update.route)
            }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Delete.route", expected: 5) {
                Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Level.Member.Delete.route)
            }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Level.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Level.List.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Level.UpdateSchemeIdRequest.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Level.UpdateSchemeIdRequest.route)
            }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Level.UpdateSchemeIdLevelId.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Level.UpdateSchemeIdLevelId.route)
            }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Level.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Level.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Project.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Project.List.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Project.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Project.Update.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Search.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Search.Run.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Members.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Members.List.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.List.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Create.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Get.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Update.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Update.route) }
            Self.record("AtlassianJiraContracts2.Issuesecurityschemes.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuesecurityschemes.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Project.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Project.List.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Properties.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Properties.List.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Properties.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Properties.Get.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Properties.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Properties.Set.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Properties.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Properties.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Alternatives.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Alternatives.List.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.List.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Create.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Get.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Update.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issuetype.LoadAvatar.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetype.LoadAvatar.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.Mapping.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.Mapping.List.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.Project.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.Project.List.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.Project.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.Project.Set.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move.Run.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.Issuetype.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.Issuetype.Update.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.Issuetype.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.Issuetype.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.List.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.Create.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.Update.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescheme.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescheme.Delete.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default.Update.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default.Update.route)
            }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Remove.Run.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Remove.Run.route)
            }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.List.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Update.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Update.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Project.ListQuery.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Project.ListQuery.route)
            }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Project.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Project.Set.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Project.ListIssueTypeScreenSchemeId.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Project.ListIssueTypeScreenSchemeId.route)
            }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.List.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Create.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Update.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Update.route) }
            Self.record("AtlassianJiraContracts2.Issuetypescreenscheme.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Issuetypescreenscheme.Delete.route) }
            Self.record("AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions.Get.route) }
            Self.record("AtlassianJiraContracts2.Jql.Autocompletedata.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Jql.Autocompletedata.Get.route) }
            Self.record("AtlassianJiraContracts2.Jql.Autocompletedata.Post.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts2.Jql.Autocompletedata.Post.route) }
            Self.record("AtlassianJiraContracts2.Jql.Function.Computation.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Jql.Function.Computation.Search.Run.route) }
            Self.record("AtlassianJiraContracts2.Jql.Function.Computation.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Jql.Function.Computation.List.route) }
            Self.record("AtlassianJiraContracts2.Jql.Function.Computation.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Jql.Function.Computation.Update.route) }
            Self.record("AtlassianJiraContracts2.Jql.Match.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Jql.Match.Run.route) }
            Self.record("AtlassianJiraContracts2.Jql.Parse.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Jql.Parse.Run.route) }
            Self.record("AtlassianJiraContracts2.Jql.Pdcleaner.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Jql.Pdcleaner.Run.route) }
            Self.record("AtlassianJiraContracts2.Jql.Sanitize.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts2.Jql.Sanitize.Run.route) }
        }
    }
#endif
