#if (os(macOS) || os(Linux)) && !DEBUG
    import Atlassian_Jira_Contracts_1
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch.Run.route) }
            Self.record("AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform.Run.route) }
            Self.record("AtlassianJiraContracts1.Agents.Sessions.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Agents.Sessions.Search.Run.route) }
            Self.record("AtlassianJiraContracts1.AnnouncementBanner.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.AnnouncementBanner.Get.route) }
            Self.record("AtlassianJiraContracts1.AnnouncementBanner.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.AnnouncementBanner.Set.route) }
            Self.record("AtlassianJiraContracts1.App.Field.Context.Configuration.List.Run.route", expected: 2) {
                Benchmark.consume(AtlassianJiraContracts1.App.Field.Context.Configuration.List.Run.route)
            }
            Self.record("AtlassianJiraContracts1.App.Field.Context.Configuration.ListFieldIdOrKey.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts1.App.Field.Context.Configuration.ListFieldIdOrKey.route)
            }
            Self.record("AtlassianJiraContracts1.App.Field.Context.Configuration.Update.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts1.App.Field.Context.Configuration.Update.route)
            }
            Self.record("AtlassianJiraContracts1.App.Field.Value.UpdateQuery.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.App.Field.Value.UpdateQuery.route) }
            Self.record("AtlassianJiraContracts1.App.Field.Value.UpdateFieldIdOrKey.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.App.Field.Value.UpdateFieldIdOrKey.route) }
            Self.record("AtlassianJiraContracts1.ApplicationProperties.AdvancedSettings.List.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts1.ApplicationProperties.AdvancedSettings.List.route)
            }
            Self.record("AtlassianJiraContracts1.ApplicationProperties.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.ApplicationProperties.List.route) }
            Self.record("AtlassianJiraContracts1.ApplicationProperties.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.ApplicationProperties.Set.route) }
            Self.record("AtlassianJiraContracts1.Applicationrole.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Applicationrole.List.route) }
            Self.record("AtlassianJiraContracts1.Applicationrole.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Applicationrole.Get.route) }
            Self.record("AtlassianJiraContracts1.Attachment.Content.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Attachment.Content.Get.route) }
            Self.record("AtlassianJiraContracts1.Attachment.Meta.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Attachment.Meta.Get.route) }
            Self.record("AtlassianJiraContracts1.Attachment.Thumbnail.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Attachment.Thumbnail.Get.route) }
            Self.record("AtlassianJiraContracts1.Attachment.Expand.Human.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Attachment.Expand.Human.Get.route) }
            Self.record("AtlassianJiraContracts1.Attachment.Expand.Raw.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Attachment.Expand.Raw.Get.route) }
            Self.record("AtlassianJiraContracts1.Attachment.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Attachment.Get.route) }
            Self.record("AtlassianJiraContracts1.Attachment.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Attachment.Delete.route) }
            Self.record("AtlassianJiraContracts1.Auditing.Record.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Auditing.Record.List.route) }
            Self.record("AtlassianJiraContracts1.Avatar.System.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Avatar.System.Get.route) }
            Self.record("AtlassianJiraContracts1.Bulk.Issues.Delete.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Bulk.Issues.Delete.Run.route) }
            Self.record("AtlassianJiraContracts1.Bulk.Issues.Fields.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Bulk.Issues.Fields.Get.route) }
            Self.record("AtlassianJiraContracts1.Bulk.Issues.Fields.Edit.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Bulk.Issues.Fields.Edit.route) }
            Self.record("AtlassianJiraContracts1.Bulk.Issues.Move.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Bulk.Issues.Move.Run.route) }
            Self.record("AtlassianJiraContracts1.Bulk.Issues.Transition.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Bulk.Issues.Transition.Get.route) }
            Self.record("AtlassianJiraContracts1.Bulk.Issues.Transition.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Bulk.Issues.Transition.Run.route) }
            Self.record("AtlassianJiraContracts1.Bulk.Issues.Unwatch.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Bulk.Issues.Unwatch.Run.route) }
            Self.record("AtlassianJiraContracts1.Bulk.Issues.Watch.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Bulk.Issues.Watch.Run.route) }
            Self.record("AtlassianJiraContracts1.Bulk.Queue.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Bulk.Queue.Get.route) }
            Self.record("AtlassianJiraContracts1.Changelog.Bulkfetch.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Changelog.Bulkfetch.Run.route) }
            Self.record("AtlassianJiraContracts1.ClassificationLevels.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.ClassificationLevels.List.route) }
            Self.record("AtlassianJiraContracts1.Comment.List.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Comment.List.Run.route) }
            Self.record("AtlassianJiraContracts1.Comment.Properties.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Comment.Properties.List.route) }
            Self.record("AtlassianJiraContracts1.Comment.Properties.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Comment.Properties.Get.route) }
            Self.record("AtlassianJiraContracts1.Comment.Properties.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Comment.Properties.Set.route) }
            Self.record("AtlassianJiraContracts1.Comment.Properties.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Comment.Properties.Delete.route) }
            Self.record("AtlassianJiraContracts1.Component.RelatedIssueCounts.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Component.RelatedIssueCounts.Get.route) }
            Self.record("AtlassianJiraContracts1.Component.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Component.List.route) }
            Self.record("AtlassianJiraContracts1.Component.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Component.Create.route) }
            Self.record("AtlassianJiraContracts1.Component.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Component.Get.route) }
            Self.record("AtlassianJiraContracts1.Component.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Component.Update.route) }
            Self.record("AtlassianJiraContracts1.Component.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Component.Delete.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Update.route", expected: 2) {
                Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Update.route)
            }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Delete.route", expected: 2) {
                Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Delete.route)
            }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Get.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Get.route)
            }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Fields.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Fields.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Fields.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Fields.Delete.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Fields.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Fields.List.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Projects.ListQuery.route", expected: 2) {
                Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Projects.ListQuery.route)
            }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Projects.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Projects.Update.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Projects.ListId.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Projects.ListId.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.List.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Create.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Get.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Update.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Delete.route) }
            Self.record("AtlassianJiraContracts1.Config.Fieldschemes.Clone.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Config.Fieldschemes.Clone.route) }
            Self.record("AtlassianJiraContracts1.Configuration.Timetracking.List.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Configuration.Timetracking.List.Run.route) }
            Self.record("AtlassianJiraContracts1.Configuration.Timetracking.Options.Get.route", expected: 2) {
                Benchmark.consume(AtlassianJiraContracts1.Configuration.Timetracking.Options.Get.route)
            }
            Self.record("AtlassianJiraContracts1.Configuration.Timetracking.Options.Set.route", expected: 2) {
                Benchmark.consume(AtlassianJiraContracts1.Configuration.Timetracking.Options.Set.route)
            }
            Self.record("AtlassianJiraContracts1.Configuration.Timetracking.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Configuration.Timetracking.Get.route) }
            Self.record("AtlassianJiraContracts1.Configuration.Timetracking.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Configuration.Timetracking.Set.route) }
            Self.record("AtlassianJiraContracts1.Configuration.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Configuration.Get.route) }
            Self.record("AtlassianJiraContracts1.CustomFieldOption.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.CustomFieldOption.Get.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Bulk.Edit.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Bulk.Edit.Run.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Gadgets.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Gadgets.List.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Search.Run.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Gadget.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Gadget.List.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Gadget.Add.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Gadget.Add.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Gadget.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Gadget.Update.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Gadget.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Gadget.Delete.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Items.Properties.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Items.Properties.List.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Items.Properties.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Items.Properties.Get.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Items.Properties.Set.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Items.Properties.Set.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Items.Properties.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Items.Properties.Delete.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.List.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Create.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Get.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Update.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Delete.route) }
            Self.record("AtlassianJiraContracts1.Dashboard.Copy.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Dashboard.Copy.route) }
            Self.record("AtlassianJiraContracts1.DataPolicy.Project.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.DataPolicy.Project.List.route) }
            Self.record("AtlassianJiraContracts1.DataPolicy.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.DataPolicy.Get.route) }
            Self.record("AtlassianJiraContracts1.Events.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Events.List.route) }
            Self.record("AtlassianJiraContracts1.Expression.Analyse.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Expression.Analyse.Run.route) }
            Self.record("AtlassianJiraContracts1.Expression.Eval.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Expression.Eval.Run.route) }
            Self.record("AtlassianJiraContracts1.Expression.Evaluate.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Expression.Evaluate.Run.route) }
            Self.record("AtlassianJiraContracts1.Field.Association.Project.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Association.Project.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Association.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Field.Association.Update.route) }
            Self.record("AtlassianJiraContracts1.Field.Association.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Field.Association.Delete.route) }
            Self.record("AtlassianJiraContracts1.Field.Search.Trashed.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Field.Search.Trashed.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Field.Search.Run.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.DefaultValue.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.DefaultValue.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.DefaultValue.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.DefaultValue.Set.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.DefaultValues.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.DefaultValues.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.DefaultValues.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.DefaultValues.Set.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("AtlassianJiraContracts1.Field.Context.Issuetypemapping.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Issuetypemapping.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Mapping.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Mapping.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Projectmapping.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Projectmapping.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Issuetype.Remove.Run.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Issuetype.Remove.Run.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Issuetype.Update.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Issuetype.Update.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Option.Move.Run.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Option.Move.Run.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Option.Issue.Delete.route", expected: 5) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Option.Issue.Delete.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Option.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Option.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Option.Create.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Option.Create.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Option.Update.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Option.Update.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Option.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Option.Delete.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Project.Remove.Run.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Project.Remove.Run.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Project.Set.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Project.Set.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Create.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Update.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Update.route) }
            Self.record("AtlassianJiraContracts1.Field.Context.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Context.Delete.route) }
            Self.record("AtlassianJiraContracts1.Field.Contexts.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Contexts.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Screens.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Screens.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Option.Suggestions.Edit.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Option.Suggestions.Edit.Run.route) }
            Self.record("AtlassianJiraContracts1.Field.Option.Suggestions.Search.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Option.Suggestions.Search.Run.route) }
            Self.record("AtlassianJiraContracts1.Field.Option.Issue.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Field.Option.Issue.Delete.route) }
            Self.record("AtlassianJiraContracts1.Field.Option.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Option.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Option.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Option.Create.route) }
            Self.record("AtlassianJiraContracts1.Field.Option.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Option.Get.route) }
            Self.record("AtlassianJiraContracts1.Field.Option.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Option.Update.route) }
            Self.record("AtlassianJiraContracts1.Field.Option.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Option.Delete.route) }
            Self.record("AtlassianJiraContracts1.Field.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Field.List.route) }
            Self.record("AtlassianJiraContracts1.Field.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts1.Field.Create.route) }
            Self.record("AtlassianJiraContracts1.Field.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Update.route) }
            Self.record("AtlassianJiraContracts1.Field.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Delete.route) }
            Self.record("AtlassianJiraContracts1.Field.Restore.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Restore.route) }
            Self.record("AtlassianJiraContracts1.Field.Trash.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Field.Trash.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfiguration.Fields.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfiguration.Fields.List.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfiguration.Fields.Update.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfiguration.Fields.Update.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfiguration.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfiguration.List.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfiguration.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfiguration.Create.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfiguration.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfiguration.Update.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfiguration.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfiguration.Delete.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Delete.Run.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Delete.Run.route)
            }
            Self.record("AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.List.route", expected: 5) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.List.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Set.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Set.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfigurationscheme.Project.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfigurationscheme.Project.List.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Set.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfigurationscheme.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfigurationscheme.List.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfigurationscheme.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfigurationscheme.Create.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfigurationscheme.Update.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfigurationscheme.Update.route) }
            Self.record("AtlassianJiraContracts1.Fieldconfigurationscheme.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts1.Fieldconfigurationscheme.Delete.route) }
        }
    }
#endif
