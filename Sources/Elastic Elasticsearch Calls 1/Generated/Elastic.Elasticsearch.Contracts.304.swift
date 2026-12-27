public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Ml.Datafeed {
    public struct Preview: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let datafeedId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeed {
    public var preview: Elastic.Elasticsearch.Path.Ml.Datafeed.Preview { .init(contract: contract, datafeedId: datafeedId) }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeed.Preview {
    public func list(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListDatafeedIdQuery,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListDatafeedId
    ) async throws(Elastic.Elasticsearch.Failure) -> [JSON] {
        try await self.contract.ml.datafeeds.preview.list(datafeedId: self.datafeedId, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionDatafeedIdQuery,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionDatafeedId
    ) async throws(Elastic.Elasticsearch.Failure) -> [JSON] {
        try await self.contract.ml.datafeeds.preview(datafeedId: self.datafeedId, query, request)
    }
}
