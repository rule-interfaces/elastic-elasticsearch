public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Profile {
    public struct Suggest: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Profile {
    public var suggest: Elastic.Elasticsearch.Path.Security.Profile.Suggest { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Profile.Suggest {
    public func get(
        _ query: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.Suggest.Reply.Get {
        try await self.contract.security.profile.suggest.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.Suggest.Reply.CallAsFunction {
        try await self.contract.security.profile.suggest(query, request)
    }
}
