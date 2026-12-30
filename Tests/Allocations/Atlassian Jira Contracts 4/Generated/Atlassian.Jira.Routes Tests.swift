#if (os(macOS) || os(Linux)) && !DEBUG
    import Atlassian_Jira_Contracts_4
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AtlassianJiraContracts4.Screenscheme.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Screenscheme.List.route) }
            Self.record("AtlassianJiraContracts4.Screenscheme.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Screenscheme.Create.route) }
            Self.record("AtlassianJiraContracts4.Screenscheme.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Screenscheme.Update.route) }
            Self.record("AtlassianJiraContracts4.Screenscheme.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Screenscheme.Delete.route) }
            Self.record("AtlassianJiraContracts4.Search.ApproximateCount.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Search.ApproximateCount.Run.route) }
            Self.record("AtlassianJiraContracts4.Search.Jql.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Search.Jql.Run.route) }
            Self.record("AtlassianJiraContracts4.Search.Jql.Post.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Search.Jql.Post.route) }
            Self.record("AtlassianJiraContracts4.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Search.Run.route) }
            Self.record("AtlassianJiraContracts4.Search.Post.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Search.Post.route) }
            Self.record("AtlassianJiraContracts4.Securitylevel.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Securitylevel.Get.route) }
            Self.record("AtlassianJiraContracts4.ServerInfo.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.ServerInfo.Get.route) }
            Self.record("AtlassianJiraContracts4.Settings.Columns.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Settings.Columns.List.route) }
            Self.record("AtlassianJiraContracts4.Settings.Columns.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Settings.Columns.Set.route) }
            Self.record("AtlassianJiraContracts4.Status.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Status.List.route) }
            Self.record("AtlassianJiraContracts4.Status.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Status.Get.route) }
            Self.record("AtlassianJiraContracts4.Statuscategory.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Statuscategory.List.route) }
            Self.record("AtlassianJiraContracts4.Statuscategory.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Statuscategory.Get.route) }
            Self.record("AtlassianJiraContracts4.Statuses.ByNames.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Statuses.ByNames.List.route) }
            Self.record("AtlassianJiraContracts4.Statuses.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Statuses.Search.Run.route) }
            Self.record("AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages.Get.route) }
            Self.record("AtlassianJiraContracts4.Statuses.ProjectUsages.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Statuses.ProjectUsages.Get.route) }
            Self.record("AtlassianJiraContracts4.Statuses.WorkflowUsages.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Statuses.WorkflowUsages.Get.route) }
            Self.record("AtlassianJiraContracts4.Statuses.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Statuses.List.route) }
            Self.record("AtlassianJiraContracts4.Statuses.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Statuses.Create.route) }
            Self.record("AtlassianJiraContracts4.Statuses.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Statuses.Update.route) }
            Self.record("AtlassianJiraContracts4.Statuses.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts4.Statuses.Delete.route) }
            Self.record("AtlassianJiraContracts4.Task.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Task.Get.route) }
            Self.record("AtlassianJiraContracts4.Task.Cancel.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Task.Cancel.route) }
            Self.record("AtlassianJiraContracts4.UiModifications.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.UiModifications.List.route) }
            Self.record("AtlassianJiraContracts4.UiModifications.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.UiModifications.Create.route) }
            Self.record("AtlassianJiraContracts4.UiModifications.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.UiModifications.Update.route) }
            Self.record("AtlassianJiraContracts4.UiModifications.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.UiModifications.Delete.route) }
            Self.record("AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Avatar.Delete.route", expected: 5) {
                Benchmark.consume(AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Avatar.Delete.route)
            }
            Self.record("AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Get.route) }
            Self.record("AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Create.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Create.route)
            }
            Self.record("AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Get.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Get.route)
            }
            Self.record("AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner.Get.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner.Get.route)
            }
            Self.record("AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Get.route) }
            Self.record("AtlassianJiraContracts4.User.Assignable.MultiProjectSearch.List.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts4.User.Assignable.MultiProjectSearch.List.route)
            }
            Self.record("AtlassianJiraContracts4.User.Assignable.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Assignable.Search.Run.route) }
            Self.record("AtlassianJiraContracts4.User.Bulk.Migration.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Bulk.Migration.List.route) }
            Self.record("AtlassianJiraContracts4.User.Bulk.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Bulk.List.route) }
            Self.record("AtlassianJiraContracts4.User.Columns.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Columns.List.route) }
            Self.record("AtlassianJiraContracts4.User.Columns.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Columns.Set.route) }
            Self.record("AtlassianJiraContracts4.User.Columns.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Columns.Delete.route) }
            Self.record("AtlassianJiraContracts4.User.Email.Bulk.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Email.Bulk.Get.route) }
            Self.record("AtlassianJiraContracts4.User.Email.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Email.Get.route) }
            Self.record("AtlassianJiraContracts4.User.Groups.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Groups.List.route) }
            Self.record("AtlassianJiraContracts4.User.Permission.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Permission.Search.Run.route) }
            Self.record("AtlassianJiraContracts4.User.Picker.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Picker.Run.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AtlassianJiraContracts4.User.Properties.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Properties.List.route) }
            Self.record("AtlassianJiraContracts4.User.Properties.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Properties.Get.route) }
            Self.record("AtlassianJiraContracts4.User.Properties.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Properties.Set.route) }
            Self.record("AtlassianJiraContracts4.User.Properties.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Properties.Delete.route) }
            Self.record("AtlassianJiraContracts4.User.Search.Query.Key.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Search.Query.Key.List.route) }
            Self.record("AtlassianJiraContracts4.User.Search.Query.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Search.Query.List.route) }
            Self.record("AtlassianJiraContracts4.User.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Search.Run.route) }
            Self.record("AtlassianJiraContracts4.User.Viewissue.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Viewissue.Search.Run.route) }
            Self.record("AtlassianJiraContracts4.User.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Get.route) }
            Self.record("AtlassianJiraContracts4.User.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Create.route) }
            Self.record("AtlassianJiraContracts4.User.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.User.Delete.route) }
            Self.record("AtlassianJiraContracts4.Users.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Users.Search.Run.route) }
            Self.record("AtlassianJiraContracts4.Users.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Users.List.route) }
            Self.record("AtlassianJiraContracts4.Version.Relatedwork.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Version.Relatedwork.Delete.route) }
            Self.record("AtlassianJiraContracts4.Version.Relatedwork.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Version.Relatedwork.List.route) }
            Self.record("AtlassianJiraContracts4.Version.Relatedwork.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Version.Relatedwork.Create.route) }
            Self.record("AtlassianJiraContracts4.Version.Relatedwork.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Version.Relatedwork.Update.route) }
            Self.record("AtlassianJiraContracts4.Version.Mergeto.Merge.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Version.Mergeto.Merge.route) }
            Self.record("AtlassianJiraContracts4.Version.RelatedIssueCounts.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Version.RelatedIssueCounts.Get.route) }
            Self.record("AtlassianJiraContracts4.Version.UnresolvedIssueCount.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Version.UnresolvedIssueCount.Get.route) }
            Self.record("AtlassianJiraContracts4.Version.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Version.Create.route) }
            Self.record("AtlassianJiraContracts4.Version.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Version.Get.route) }
            Self.record("AtlassianJiraContracts4.Version.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Version.Update.route) }
            Self.record("AtlassianJiraContracts4.Version.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Version.Delete.route) }
            Self.record("AtlassianJiraContracts4.Version.Move.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Version.Move.route) }
            Self.record("AtlassianJiraContracts4.Version.RemoveAndSwap.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Version.RemoveAndSwap.route) }
            Self.record("AtlassianJiraContracts4.Webhook.Failed.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Webhook.Failed.List.route) }
            Self.record("AtlassianJiraContracts4.Webhook.Refresh.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Webhook.Refresh.Run.route) }
            Self.record("AtlassianJiraContracts4.Webhook.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Webhook.List.route) }
            Self.record("AtlassianJiraContracts4.Webhook.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Webhook.Create.route) }
            Self.record("AtlassianJiraContracts4.Webhook.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Webhook.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflow.History.List.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflow.History.List.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflow.History.Read.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflow.History.Read.route) }
            Self.record("AtlassianJiraContracts4.Workflow.Rule.Config.Delete.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflow.Rule.Config.Delete.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflow.Rule.Config.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflow.Rule.Config.List.route) }
            Self.record("AtlassianJiraContracts4.Workflow.Rule.Config.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflow.Rule.Config.Update.route) }
            Self.record("AtlassianJiraContracts4.Workflow.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflow.Search.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflow.Project.IssueTypeUsages.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts4.Workflow.Project.IssueTypeUsages.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflow.ProjectUsages.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflow.ProjectUsages.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflow.WorkflowSchemes.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflow.WorkflowSchemes.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflow.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflow.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflows.Capabilities.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.Capabilities.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflows.Copy.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.Copy.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflows.Create.Validation.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.Create.Validation.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflows.Create.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.Create.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflows.DefaultEditor.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.DefaultEditor.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflows.Preview.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.Preview.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflows.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.Search.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflows.Update.Validation.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.Update.Validation.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflows.Update.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.Update.Run.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("AtlassianJiraContracts4.Workflows.Read.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflows.Read.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Project.Switch.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Project.Switch.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Project.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Project.List.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Project.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Project.Set.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Read.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Read.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Update.Mappings.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Update.Mappings.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Update.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Update.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.ProjectUsages.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.ProjectUsages.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Default.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Default.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Default.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Default.Update.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Default.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Default.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Default.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Default.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Default.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Default.Update.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Default.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Default.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Set.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Issuetype.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Publish.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Publish.Run.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Update.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Workflow.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Update.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Draft.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Draft.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Issuetype.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Issuetype.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Issuetype.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Issuetype.Set.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Issuetype.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Issuetype.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Workflow.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Workflow.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Workflow.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Workflow.Update.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Workflow.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Workflow.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.List.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Create.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Get.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Replace.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Replace.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.Delete.route) }
            Self.record("AtlassianJiraContracts4.Workflowscheme.CreateDraft.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts4.Workflowscheme.CreateDraft.route) }
            Self.record("AtlassianJiraContracts4.Worklog.Deleted.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Worklog.Deleted.List.route) }
            Self.record("AtlassianJiraContracts4.Worklog.List.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Worklog.List.Run.route) }
            Self.record("AtlassianJiraContracts4.Worklog.Updated.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Worklog.Updated.List.route) }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.List.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.List.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.Get.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.Get.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.Update.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.Update.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.Delete.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.Delete.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.List.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.List.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Create.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Create.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Delete.route", expected: 5) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Delete.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Update.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field.Update.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties.Update.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties.Update.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.Run.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search.Run.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Get.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Get.route)
            }
        }

        @Test
        func `Routes 4`() {
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Create.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task.Create.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry.List.route", expected: 6) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry.List.route)
            }
            Self.record("AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.List.route) }
            Self.record("AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Get.route) }
            Self.record("AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Update.route) }
            Self.record("AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Delete.route) }
            Self.record("AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk.Read.route", expected: 2) {
                Benchmark.consume(AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk.Read.route)
            }
        }
    }
#endif
