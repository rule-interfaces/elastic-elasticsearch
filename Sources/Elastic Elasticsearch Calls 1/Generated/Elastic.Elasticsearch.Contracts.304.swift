import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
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
        start: Elastic.Elasticsearch.DateTimeForm? = nil,
        end: Elastic.Elasticsearch.DateTimeForm? = nil,
        datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil,
        jobConfig: Elastic.Elasticsearch.MlJobConfig? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [JSON] {
        try await self.contract.ml.datafeeds.preview.list(
            datafeedId: self.datafeedId,
            ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListDatafeedIdQuery(start: start, end: end),
            ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListDatafeedId(datafeedConfig: datafeedConfig, jobConfig: jobConfig)
        )
    }

    public func callAsFunction(
        start: Elastic.Elasticsearch.DateTimeForm? = nil,
        end: Elastic.Elasticsearch.DateTimeForm? = nil,
        datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil,
        jobConfig: Elastic.Elasticsearch.MlJobConfig? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [JSON] {
        try await self.contract.ml.datafeeds.preview(
            datafeedId: self.datafeedId,
            ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionDatafeedIdQuery(start: start, end: end),
            ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionDatafeedId(datafeedConfig: datafeedConfig, jobConfig: jobConfig)
        )
    }
}
