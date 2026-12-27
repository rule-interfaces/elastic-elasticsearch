public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public struct Mappings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public var mappings: Elastic.Elasticsearch.Path.DataStream.Item.Mappings { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Item.Mappings {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Mappings.Reply.Get {
        try await self.contract.dataStream.mappings.get(name: self.name, ElasticElasticsearchContracts3.DataStream.Mappings.Request.GetQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        _ query: ElasticElasticsearchContracts3.DataStream.Mappings.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Mappings.Reply.Replace {
        try await self.contract.dataStream.mappings.replace(name: self.name, query, request)
    }
}
