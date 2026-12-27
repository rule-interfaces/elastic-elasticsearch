public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Ml.Datafeeds {
    public struct Preview: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeeds {
    public var preview: Elastic.Elasticsearch.Path.Ml.Datafeeds.Preview { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeeds.Preview {
    public func list(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListQuery2,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> [JSON] {
        try await self.contract.ml.datafeeds.preview.list(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> [JSON] {
        try await self.contract.ml.datafeeds.preview(query, request)
    }
}
