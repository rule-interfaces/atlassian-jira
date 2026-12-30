#if (os(macOS) || os(Linux)) && !DEBUG
    import Atlassian_Jira_Contracts_3
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AtlassianJiraContracts3.Label.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Label.List.route) }
            Self.record("AtlassianJiraContracts3.License.ApproximateLicenseCount.ProductValue.Get.route", expected: 3) {
                Benchmark.consume(AtlassianJiraContracts3.License.ApproximateLicenseCount.ProductValue.Get.route)
            }
            Self.record("AtlassianJiraContracts3.License.ApproximateLicenseCount.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.License.ApproximateLicenseCount.Get.route) }
            Self.record("AtlassianJiraContracts3.Mypermissions.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Mypermissions.Get.route) }
            Self.record("AtlassianJiraContracts3.Mypreferences.Locale.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Mypreferences.Locale.Get.route) }
            Self.record("AtlassianJiraContracts3.Mypreferences.Locale.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Mypreferences.Locale.Set.route) }
            Self.record("AtlassianJiraContracts3.Mypreferences.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Mypreferences.Get.route) }
            Self.record("AtlassianJiraContracts3.Mypreferences.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Mypreferences.Set.route) }
            Self.record("AtlassianJiraContracts3.Mypreferences.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Mypreferences.Delete.route) }
            Self.record("AtlassianJiraContracts3.Myself.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Myself.Get.route) }
            Self.record("AtlassianJiraContracts3.Notificationscheme.Project.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Notificationscheme.Project.List.route) }
            Self.record("AtlassianJiraContracts3.Notificationscheme.Notification.Delete.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts3.Notificationscheme.Notification.Delete.route)
            }
            Self.record("AtlassianJiraContracts3.Notificationscheme.Notification.Update.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts3.Notificationscheme.Notification.Update.route)
            }
            Self.record("AtlassianJiraContracts3.Notificationscheme.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Notificationscheme.List.route) }
            Self.record("AtlassianJiraContracts3.Notificationscheme.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Notificationscheme.Create.route) }
            Self.record("AtlassianJiraContracts3.Notificationscheme.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Notificationscheme.Get.route) }
            Self.record("AtlassianJiraContracts3.Notificationscheme.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Notificationscheme.Update.route) }
            Self.record("AtlassianJiraContracts3.Notificationscheme.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Notificationscheme.Delete.route) }
            Self.record("AtlassianJiraContracts3.Permissions.Check.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Permissions.Check.Run.route) }
            Self.record("AtlassianJiraContracts3.Permissions.Project.Permitted.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Permissions.Project.Permitted.route) }
            Self.record("AtlassianJiraContracts3.Permissions.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Permissions.Get.route) }
            Self.record("AtlassianJiraContracts3.Permissionscheme.Permission.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Permissionscheme.Permission.List.route) }
            Self.record("AtlassianJiraContracts3.Permissionscheme.Permission.Create.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Permissionscheme.Permission.Create.route) }
            Self.record("AtlassianJiraContracts3.Permissionscheme.Permission.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Permissionscheme.Permission.Get.route) }
            Self.record("AtlassianJiraContracts3.Permissionscheme.Permission.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Permissionscheme.Permission.Delete.route) }
            Self.record("AtlassianJiraContracts3.Permissionscheme.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Permissionscheme.List.route) }
            Self.record("AtlassianJiraContracts3.Permissionscheme.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Permissionscheme.Create.route) }
            Self.record("AtlassianJiraContracts3.Permissionscheme.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Permissionscheme.Get.route) }
            Self.record("AtlassianJiraContracts3.Permissionscheme.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Permissionscheme.Update.route) }
            Self.record("AtlassianJiraContracts3.Permissionscheme.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Permissionscheme.Delete.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Archive.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Archive.Run.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Add.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Add.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Get.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Update.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Delete.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Create.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Get.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Update.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Team.Planonly.Delete.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Team.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Team.List.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Trash.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Trash.Run.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.List.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Create.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Get.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Update.route) }
            Self.record("AtlassianJiraContracts3.Plans.Plan.Duplicate.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Plans.Plan.Duplicate.route) }
            Self.record("AtlassianJiraContracts3.Policies.Project.Policies.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Policies.Project.Policies.Set.route) }
            Self.record("AtlassianJiraContracts3.Policies.Project.Rules.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Policies.Project.Rules.List.route) }
            Self.record("AtlassianJiraContracts3.Policies.Project.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Policies.Project.List.route) }
            Self.record("AtlassianJiraContracts3.Policies.Project.Validate.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Policies.Project.Validate.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AtlassianJiraContracts3.Policies.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Policies.List.route) }
            Self.record("AtlassianJiraContracts3.Policies.Apply.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Policies.Apply.route) }
            Self.record("AtlassianJiraContracts3.Policies.Remove.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Policies.Remove.route) }
            Self.record("AtlassianJiraContracts3.Priority.Default.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priority.Default.Set.route) }
            Self.record("AtlassianJiraContracts3.Priority.Move.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priority.Move.Run.route) }
            Self.record("AtlassianJiraContracts3.Priority.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priority.Search.Run.route) }
            Self.record("AtlassianJiraContracts3.Priority.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priority.List.route) }
            Self.record("AtlassianJiraContracts3.Priority.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priority.Create.route) }
            Self.record("AtlassianJiraContracts3.Priority.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Priority.Get.route) }
            Self.record("AtlassianJiraContracts3.Priority.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Priority.Update.route) }
            Self.record("AtlassianJiraContracts3.Priority.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priority.Delete.route) }
            Self.record("AtlassianJiraContracts3.Priorityscheme.Mappings.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priorityscheme.Mappings.Run.route) }
            Self.record("AtlassianJiraContracts3.Priorityscheme.Priorities.Available.List.route", expected: 2) {
                Benchmark.consume(AtlassianJiraContracts3.Priorityscheme.Priorities.Available.List.route)
            }
            Self.record("AtlassianJiraContracts3.Priorityscheme.Priorities.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Priorityscheme.Priorities.List.route) }
            Self.record("AtlassianJiraContracts3.Priorityscheme.Projects.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Priorityscheme.Projects.List.route) }
            Self.record("AtlassianJiraContracts3.Priorityscheme.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priorityscheme.List.route) }
            Self.record("AtlassianJiraContracts3.Priorityscheme.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priorityscheme.Create.route) }
            Self.record("AtlassianJiraContracts3.Priorityscheme.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priorityscheme.Update.route) }
            Self.record("AtlassianJiraContracts3.Priorityscheme.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Priorityscheme.Delete.route) }
            Self.record("AtlassianJiraContracts3.Project.Recent.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Project.Recent.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Project.Search.Run.route) }
            Self.record("AtlassianJiraContracts3.Project.TypeValue.Accessible.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Project.TypeValue.Accessible.List.route) }
            Self.record("AtlassianJiraContracts3.Project.TypeValue.Accessible.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.TypeValue.Accessible.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.TypeValue.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Project.TypeValue.List.route) }
            Self.record("AtlassianJiraContracts3.Project.TypeValue.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.TypeValue.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.Avatar.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Avatar.Update.route) }
            Self.record("AtlassianJiraContracts3.Project.Avatar.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Avatar.Delete.route) }
            Self.record("AtlassianJiraContracts3.Project.Avatars.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Avatars.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.ClassificationConfig.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.ClassificationConfig.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.ClassificationLevel.Default.Get.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts3.Project.ClassificationLevel.Default.Get.route)
            }
            Self.record("AtlassianJiraContracts3.Project.ClassificationLevel.Default.Update.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts3.Project.ClassificationLevel.Default.Update.route)
            }
            Self.record("AtlassianJiraContracts3.Project.ClassificationLevel.Default.Delete.route", expected: 4) {
                Benchmark.consume(AtlassianJiraContracts3.Project.ClassificationLevel.Default.Delete.route)
            }
            Self.record("AtlassianJiraContracts3.Project.Component.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Component.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Components.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Components.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Features.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Features.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Features.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Features.Update.route) }
            Self.record("AtlassianJiraContracts3.Project.Properties.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Properties.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Properties.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Properties.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.Properties.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Properties.Set.route) }
            Self.record("AtlassianJiraContracts3.Project.Properties.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Properties.Delete.route) }
            Self.record("AtlassianJiraContracts3.Project.Role.GetProjectIdOrKey.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Role.GetProjectIdOrKey.route) }
            Self.record("AtlassianJiraContracts3.Project.Role.GetProjectIdOrKeyId.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Role.GetProjectIdOrKeyId.route) }
            Self.record("AtlassianJiraContracts3.Project.Role.Add.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Role.Add.route) }
            Self.record("AtlassianJiraContracts3.Project.Role.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Role.Set.route) }
            Self.record("AtlassianJiraContracts3.Project.Role.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Role.Delete.route) }
            Self.record("AtlassianJiraContracts3.Project.Roledetails.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Roledetails.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Statuses.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Statuses.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Version.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Version.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Versions.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Versions.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Email.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Email.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("AtlassianJiraContracts3.Project.Email.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Email.Update.route) }
            Self.record("AtlassianJiraContracts3.Project.Hierarchy.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Hierarchy.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.Issuesecuritylevelscheme.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Issuesecuritylevelscheme.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.Notificationscheme.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Notificationscheme.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.Permissionscheme.Get.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Permissionscheme.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.Permissionscheme.Set.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Permissionscheme.Set.route) }
            Self.record("AtlassianJiraContracts3.Project.Securitylevel.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Project.Securitylevel.List.route) }
            Self.record("AtlassianJiraContracts3.Project.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Project.List.route) }
            Self.record("AtlassianJiraContracts3.Project.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Project.Create.route) }
            Self.record("AtlassianJiraContracts3.Project.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Get.route) }
            Self.record("AtlassianJiraContracts3.Project.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Project.Update.route) }
            Self.record("AtlassianJiraContracts3.Project.DeleteProjectIdOrKeyQuery.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Project.DeleteProjectIdOrKeyQuery.route) }
            Self.record("AtlassianJiraContracts3.Project.Archive.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Archive.route) }
            Self.record("AtlassianJiraContracts3.Project.LoadAvatar.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.LoadAvatar.route) }
            Self.record("AtlassianJiraContracts3.Project.DeleteProjectIdOrKey.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.DeleteProjectIdOrKey.route) }
            Self.record("AtlassianJiraContracts3.Project.Restore.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Project.Restore.route) }
            Self.record("AtlassianJiraContracts3.ProjectTemplate.EditTemplate.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.ProjectTemplate.EditTemplate.Run.route) }
            Self.record("AtlassianJiraContracts3.ProjectTemplate.LiveTemplate.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.ProjectTemplate.LiveTemplate.Get.route) }
            Self.record("AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate.Run.route) }
            Self.record("AtlassianJiraContracts3.ProjectTemplate.SaveTemplate.Run.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.ProjectTemplate.SaveTemplate.Run.route) }
            Self.record("AtlassianJiraContracts3.ProjectTemplate.Create.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.ProjectTemplate.Create.route) }
            Self.record("AtlassianJiraContracts3.ProjectCategory.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.ProjectCategory.List.route) }
            Self.record("AtlassianJiraContracts3.ProjectCategory.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.ProjectCategory.Create.route) }
            Self.record("AtlassianJiraContracts3.ProjectCategory.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.ProjectCategory.Get.route) }
            Self.record("AtlassianJiraContracts3.ProjectCategory.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.ProjectCategory.Update.route) }
            Self.record("AtlassianJiraContracts3.ProjectCategory.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.ProjectCategory.Delete.route) }
            Self.record("AtlassianJiraContracts3.Projects.Fields.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Projects.Fields.List.route) }
            Self.record("AtlassianJiraContracts3.Projectvalidate.Key.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Projectvalidate.Key.Get.route) }
            Self.record("AtlassianJiraContracts3.Projectvalidate.ValidProjectKey.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Projectvalidate.ValidProjectKey.Get.route) }
            Self.record("AtlassianJiraContracts3.Projectvalidate.ValidProjectName.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Projectvalidate.ValidProjectName.Get.route) }
            Self.record("AtlassianJiraContracts3.Redact.Status.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Redact.Status.Get.route) }
            Self.record("AtlassianJiraContracts3.Redact.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Redact.Create.route) }
            Self.record("AtlassianJiraContracts3.Resolution.Default.Set.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Resolution.Default.Set.route) }
            Self.record("AtlassianJiraContracts3.Resolution.Move.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Resolution.Move.Run.route) }
            Self.record("AtlassianJiraContracts3.Resolution.Search.Run.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Resolution.Search.Run.route) }
            Self.record("AtlassianJiraContracts3.Resolution.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Resolution.List.route) }
            Self.record("AtlassianJiraContracts3.Resolution.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Resolution.Create.route) }
            Self.record("AtlassianJiraContracts3.Resolution.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Resolution.Get.route) }
            Self.record("AtlassianJiraContracts3.Resolution.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Resolution.Update.route) }
            Self.record("AtlassianJiraContracts3.Resolution.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Resolution.Delete.route) }
            Self.record("AtlassianJiraContracts3.Role.Actors.Get.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Role.Actors.Get.route) }
            Self.record("AtlassianJiraContracts3.Role.Actors.Add.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Role.Actors.Add.route) }
            Self.record("AtlassianJiraContracts3.Role.Actors.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Role.Actors.Delete.route) }
            Self.record("AtlassianJiraContracts3.Role.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Role.List.route) }
            Self.record("AtlassianJiraContracts3.Role.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Role.Create.route) }
            Self.record("AtlassianJiraContracts3.Role.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Role.Get.route) }
            Self.record("AtlassianJiraContracts3.Role.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Role.Update.route) }
            Self.record("AtlassianJiraContracts3.Role.Replace.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Role.Replace.route) }
            Self.record("AtlassianJiraContracts3.Role.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Role.Delete.route) }
            Self.record("AtlassianJiraContracts3.Screens.AddToDefault.Add.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Screens.AddToDefault.Add.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("AtlassianJiraContracts3.Screens.Tabs.Fields.List.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.Fields.List.route) }
            Self.record("AtlassianJiraContracts3.Screens.Tabs.Fields.Add.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.Fields.Add.route) }
            Self.record("AtlassianJiraContracts3.Screens.Tabs.Fields.Delete.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.Fields.Delete.route) }
            Self.record("AtlassianJiraContracts3.Screens.Tabs.Fields.Move.route", expected: 5) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.Fields.Move.route) }
            Self.record("AtlassianJiraContracts3.Screens.Tabs.Move.Apply.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.Move.Apply.route) }
            Self.record("AtlassianJiraContracts3.Screens.Tabs.Get.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.Get.route) }
            Self.record("AtlassianJiraContracts3.Screens.Tabs.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.List.route) }
            Self.record("AtlassianJiraContracts3.Screens.Tabs.Add.route", expected: 4) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.Add.route) }
            Self.record("AtlassianJiraContracts3.Screens.Tabs.Update.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.Update.route) }
            Self.record("AtlassianJiraContracts3.Screens.Tabs.Delete.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Screens.Tabs.Delete.route) }
            Self.record("AtlassianJiraContracts3.Screens.AvailableFields.List.route", expected: 3) { Benchmark.consume(AtlassianJiraContracts3.Screens.AvailableFields.List.route) }
            Self.record("AtlassianJiraContracts3.Screens.List.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Screens.List.route) }
            Self.record("AtlassianJiraContracts3.Screens.Create.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Screens.Create.route) }
            Self.record("AtlassianJiraContracts3.Screens.Update.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Screens.Update.route) }
            Self.record("AtlassianJiraContracts3.Screens.Delete.route", expected: 2) { Benchmark.consume(AtlassianJiraContracts3.Screens.Delete.route) }
        }
    }
#endif
