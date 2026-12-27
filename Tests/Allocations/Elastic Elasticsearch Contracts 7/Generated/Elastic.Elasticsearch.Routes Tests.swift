#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch_Contracts_7
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Activate.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Activate.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Disable.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Disable.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Disable.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Disable.Put.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Enable.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Enable.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Enable.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Enable.Put.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Get.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Get.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Run.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Run.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Suggest.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Suggest.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Suggest.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Suggest.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Data.Create.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Data.Create.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Data.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Data.Replace.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Profile.Get.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Profile.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Authenticate.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Authenticate.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Role.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Role.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Role.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Role.Create.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Role.DeleteQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Role.DeleteQuery.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Role.ClearCache.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Role.ClearCache.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Role.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Role.GetName.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Role.Post.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Role.Post.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Role.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Role.Replace.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Role.DeleteName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Role.DeleteName.route) }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Create.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Create.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.Clone.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.Clone.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.Clone.Put.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.Clone.Put.route) }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.Grant.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.Grant.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.ClearCache.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.ClearCache.route) }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.Create.route) }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.ReplaceQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.ReplaceQuery.route) }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.Delete.route) }
            Self.record("ElasticElasticsearchContracts7.Security.ApiKey.ReplaceId.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.ApiKey.ReplaceId.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.Password.Username.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Password.Username.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.User.Password.PutUsername.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Password.PutUsername.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.User.Password.Query.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Password.Query.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.Password.PutQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Password.PutQuery.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.User.Disable.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Disable.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.Disable.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Disable.Put.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.Enable.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Enable.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.Enable.Put.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Enable.Put.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.Privileges.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Privileges.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.HasPrivileges.GetRequest.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.User.HasPrivileges.GetRequest.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.User.HasPrivileges.Request.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.User.HasPrivileges.Request.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.User.HasPrivileges.GetUser.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.User.HasPrivileges.GetUser.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.User.HasPrivileges.User.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.User.HasPrivileges.User.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.User.GetUsername.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.GetUsername.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.Post.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Post.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.Replace.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Replace.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.Delete.route) }
            Self.record("ElasticElasticsearchContracts7.Security.User.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.User.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Privilege.Builtin.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Privilege.Builtin.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElasticElasticsearchContracts7.Security.Privilege.ClearCache.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Privilege.ClearCache.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Privilege.GetApplicationName.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Privilege.GetApplicationName.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Privilege.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Privilege.Delete.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Privilege.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Privilege.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Privilege.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Privilege.Create.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Privilege.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Privilege.Replace.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Privilege.GetApplication.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Privilege.GetApplication.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Realm.ClearCache.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Realm.ClearCache.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Service.Credential.Token.ClearCache.route", expected: 4) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.Credential.Token.ClearCache.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Service.Credential.Token.Post.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.Credential.Token.Post.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Service.Credential.Token.Replace.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.Credential.Token.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Service.Credential.Token.Delete.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.Credential.Token.Delete.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Service.Credential.Token.Create.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.Credential.Token.Create.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Service.Credential.Get.route", expected: 3) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.Credential.Get.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Service.GetNamespaceService.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.GetNamespaceService.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Service.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.Replace.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Service.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.Delete.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Service.GetNamespaceQuery.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.GetNamespaceQuery.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Service.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Service.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Create.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Create.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Replace.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Replace.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.DelegatePki.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.DelegatePki.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.RoleMapping.GetName.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.RoleMapping.GetName.route) }
            Self.record("ElasticElasticsearchContracts7.Security.RoleMapping.Post.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.RoleMapping.Post.route) }
            Self.record("ElasticElasticsearchContracts7.Security.RoleMapping.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.RoleMapping.Replace.route) }
            Self.record("ElasticElasticsearchContracts7.Security.RoleMapping.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.RoleMapping.Delete.route) }
            Self.record("ElasticElasticsearchContracts7.Security.RoleMapping.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.RoleMapping.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Enroll.Kibana.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Enroll.Kibana.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Enroll.Node.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Enroll.Node.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Settings.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Settings.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Settings.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Settings.Replace.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Stats.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Stats.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Oauth2.Token.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Oauth2.Token.Create.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Oauth2.Token.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Oauth2.Token.Delete.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Oidc.Authenticate.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Oidc.Authenticate.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Oidc.Logout.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Oidc.Logout.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Oidc.Prepare.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Oidc.Prepare.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Query.ApiKey.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Query.ApiKey.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Query.ApiKey.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Query.ApiKey.Create.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Query.Role.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Query.Role.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Query.Role.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Query.Role.Create.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Query.User.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Query.User.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Query.User.Create.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Query.User.Create.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Saml.Authenticate.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Saml.Authenticate.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Saml.CompleteLogout.Run.route", expected: 2) {
                Benchmark.consume(ElasticElasticsearchContracts7.Security.Saml.CompleteLogout.Run.route)
            }
            Self.record("ElasticElasticsearchContracts7.Security.Saml.Invalidate.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Saml.Invalidate.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Saml.Logout.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Saml.Logout.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Saml.Prepare.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Saml.Prepare.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Security.Saml.Metadata.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Security.Saml.Metadata.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Slm.Policy.Execute.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.Policy.Execute.Run.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElasticElasticsearchContracts7.Slm.Policy.GetPolicyId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.Policy.GetPolicyId.route) }
            Self.record("ElasticElasticsearchContracts7.Slm.Policy.Replace.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.Policy.Replace.route) }
            Self.record("ElasticElasticsearchContracts7.Slm.Policy.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.Policy.Delete.route) }
            Self.record("ElasticElasticsearchContracts7.Slm.Policy.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.Policy.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts7.Slm.ExecuteRetention.Run.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.ExecuteRetention.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Slm.Stats.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.Stats.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Slm.Status.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.Status.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Slm.Start.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.Start.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Slm.Stop.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Slm.Stop.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Sql.Close.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Sql.Close.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Sql.Async.Delete.Delete.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Sql.Async.Delete.Delete.route) }
            Self.record("ElasticElasticsearchContracts7.Sql.Async.Status.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Sql.Async.Status.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Sql.Async.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Sql.Async.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Sql.Translate.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Sql.Translate.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Sql.Translate.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Sql.Translate.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Sql.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Sql.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Sql.Run.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Sql.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Ssl.Certificates.List.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Ssl.Certificates.List.route) }
            Self.record("ElasticElasticsearchContracts7.Streams.Status.Get.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Streams.Status.Get.route) }
            Self.record("ElasticElasticsearchContracts7.Streams.Disable.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Streams.Disable.route) }
            Self.record("ElasticElasticsearchContracts7.Streams.Enable.route", expected: 3) { Benchmark.consume(ElasticElasticsearchContracts7.Streams.Enable.route) }
            Self.record("ElasticElasticsearchContracts7.Synonyms.GetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Synonyms.GetId.route) }
            Self.record("ElasticElasticsearchContracts7.Synonyms.ReplaceId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Synonyms.ReplaceId.route) }
            Self.record("ElasticElasticsearchContracts7.Synonyms.DeleteId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Synonyms.DeleteId.route) }
            Self.record("ElasticElasticsearchContracts7.Synonyms.GetSetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Synonyms.GetSetId.route) }
            Self.record("ElasticElasticsearchContracts7.Synonyms.ReplaceSetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Synonyms.ReplaceSetId.route) }
            Self.record("ElasticElasticsearchContracts7.Synonyms.DeleteSetId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Synonyms.DeleteSetId.route) }
            Self.record("ElasticElasticsearchContracts7.Synonyms.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Synonyms.GetQuery.route) }
            Self.record("ElasticElasticsearchContracts7.Tasks.Cancel.Run.route", expected: 4) { Benchmark.consume(ElasticElasticsearchContracts7.Tasks.Cancel.Run.route) }
            Self.record("ElasticElasticsearchContracts7.Tasks.CancelTaskId.route", expected: 5) { Benchmark.consume(ElasticElasticsearchContracts7.Tasks.CancelTaskId.route) }
            Self.record("ElasticElasticsearchContracts7.Tasks.GetTaskId.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Tasks.GetTaskId.route) }
            Self.record("ElasticElasticsearchContracts7.Tasks.GetQuery.route", expected: 2) { Benchmark.consume(ElasticElasticsearchContracts7.Tasks.GetQuery.route) }
        }
    }
#endif
