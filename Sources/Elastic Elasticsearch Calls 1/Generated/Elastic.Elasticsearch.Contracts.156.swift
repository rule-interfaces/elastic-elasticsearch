public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public struct Options: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public var options: Elastic.Elasticsearch.Path.DataStream.Item.Options { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Item.Options {
    public func get(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Options.Reply.Get {
        try await self.contract.dataStream.options.get(
            name: self.name,
            ElasticElasticsearchContracts3.DataStream.Options.Request.GetQuery(expandWildcards: expandWildcards, masterTimeout: masterTimeout)
        )
    }

    public func replace(
        _ query: ElasticElasticsearchContracts3.DataStream.Options.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts3.DataStream.Options.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dataStream.options.replace(name: self.name, query, request)
    }

    public func delete(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dataStream.options.delete(
            name: self.name,
            ElasticElasticsearchContracts3.DataStream.Options.Request.DeleteQuery(expandWildcards: expandWildcards, masterTimeout: masterTimeout, timeout: timeout)
        )
    }
}
