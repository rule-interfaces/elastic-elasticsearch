import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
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
        start: Elastic.Elasticsearch.DateTimeForm? = nil,
        end: Elastic.Elasticsearch.DateTimeForm? = nil,
        datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil,
        jobConfig: Elastic.Elasticsearch.MlJobConfig? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [JSON] {
        try await self.contract.ml.datafeeds.preview.list(
            ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListQuery2(start: start, end: end),
            ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListQuery(datafeedConfig: datafeedConfig, jobConfig: jobConfig)
        )
    }

    public func callAsFunction(
        start: Elastic.Elasticsearch.DateTimeForm? = nil,
        end: Elastic.Elasticsearch.DateTimeForm? = nil,
        datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil,
        jobConfig: Elastic.Elasticsearch.MlJobConfig? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [JSON] {
        try await self.contract.ml.datafeeds.preview(
            ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionQuery2(start: start, end: end),
            ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionQuery(datafeedConfig: datafeedConfig, jobConfig: jobConfig)
        )
    }
}
