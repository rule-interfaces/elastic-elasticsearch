public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public struct Job: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public func job(_ jobId: String) -> Elastic.Elasticsearch.Path.Cat.Ml.Job { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.Job {
    public func list(
        allowNoMatch: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatAnomalyDetectorColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatAnomalyDetectorColumnsForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.Request.ListJobIdQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.Request.ListJobIdQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlJobsJobsRecord] {
        try await self.contract.cat.ml.anomalyDetectors.list(
            jobId: self.jobId,
            ElasticElasticsearchContracts1.Cat.Ml.AnomalyDetectors.Request.ListJobIdQuery(allowNoMatch: allowNoMatch, h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
