public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public struct AnomalyDetectors: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public var anomalyDetectors: Elastic.Elasticsearch.Path.Cat.Ml.AnomalyDetectors { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.AnomalyDetectors {
    public func list(
        allowNoMatch: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatAnomalyDetectorColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatAnomalyDetectorColumnsForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlJobsJobsRecord] {
        try await self.contract.cat.ml.anomalyDetectors.list(
            ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.Request.ListQuery(allowNoMatch: allowNoMatch, h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
