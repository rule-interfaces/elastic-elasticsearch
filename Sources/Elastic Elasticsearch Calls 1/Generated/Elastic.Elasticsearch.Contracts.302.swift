public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml {
    public struct Datafeed: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let datafeedId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public func datafeed(_ datafeedId: String) -> Elastic.Elasticsearch.Path.Ml.Datafeed { .init(contract: contract, datafeedId: datafeedId) }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeed {
    public func get(allowNoMatch: Bool? = nil, excludeGenerated: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.GetDatafeedId {
        try await self.contract.ml.datafeeds.get(
            datafeedId: self.datafeedId,
            ElasticElasticsearchContracts5.Ml.Datafeeds.Request.GetDatafeedIdQuery(allowNoMatch: allowNoMatch, excludeGenerated: excludeGenerated)
        )
    }

    public func replace(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Replace {
        try await self.contract.ml.datafeeds.replace(datafeedId: self.datafeedId, query, request)
    }

    public func delete(force: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.datafeeds.delete(datafeedId: self.datafeedId, ElasticElasticsearchContracts5.Ml.Datafeeds.Request.DeleteQuery(force: force))
    }

    public func start(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.StartQuery,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Start
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Start {
        try await self.contract.ml.datafeeds.start(datafeedId: self.datafeedId, query, request)
    }

    public func stop(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.StopQuery,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Stop
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Stop {
        try await self.contract.ml.datafeeds.stop(datafeedId: self.datafeedId, query, request)
    }

    public func update(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.UpdateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Update
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Update {
        try await self.contract.ml.datafeeds.update(datafeedId: self.datafeedId, query, request)
    }
}
