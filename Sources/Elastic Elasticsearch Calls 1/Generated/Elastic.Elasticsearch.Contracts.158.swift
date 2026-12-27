public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public struct Settings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public var settings: Elastic.Elasticsearch.Path.DataStream.Item.Settings { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Item.Settings {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Settings.Reply.Get {
        try await self.contract.dataStream.settings.get(name: self.name, ElasticElasticsearchContracts3.DataStream.Settings.Request.GetQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        _ query: ElasticElasticsearchContracts3.DataStream.Settings.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Settings.Reply.Replace {
        try await self.contract.dataStream.settings.replace(name: self.name, query, request)
    }
}
