public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Application.SearchApplication.Item {
    public struct Search: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Application.SearchApplication.Item {
    public var search: Elastic.Elasticsearch.Path.Application.SearchApplication.Item.Search { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Application.SearchApplication.Item.Search {
    public func get(typedKeys: Bool? = nil, params: [String: JSON]? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.application.searchApplication.search.get(
            name: self.name,
            ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.GetQuery(typedKeys: typedKeys),
            ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.Get(params: params)
        )
    }

    public func callAsFunction(typedKeys: Bool? = nil, params: [String: JSON]? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.application.searchApplication.search(
            name: self.name,
            ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.CallAsFunctionQuery(typedKeys: typedKeys),
            ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.CallAsFunction(params: params)
        )
    }
}
