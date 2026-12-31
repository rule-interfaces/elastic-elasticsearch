public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5
public import JSON

extension Elastic.Elasticsearch.Path.Item.Shrink {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let target: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Shrink {
    public func callAsFunction(_ target: String) -> Elastic.Elasticsearch.Path.Item.Shrink.Item { .init(contract: contract, index: index, target: target) }
}

extension Elastic.Elasticsearch.Path.Item.Shrink.Item {
    public func callAsFunction(
        masterTimeout: String? = nil,
        timeout: String? = nil,
        waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
        aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
        settings: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Shrink.Reply.CallAsFunction {
        try await self.contract.shrink(
            index: self.index,
            target: self.target,
            ElasticElasticsearchContracts3.Shrink.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout, timeout: timeout, waitForActiveShards: waitForActiveShards),
            ElasticElasticsearchContracts3.Shrink.RequestValues.CallAsFunction(aliases: aliases, settings: settings)
        )
    }

    public func put(
        masterTimeout: String? = nil,
        timeout: String? = nil,
        waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
        aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
        settings: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Shrink.Reply.Put {
        try await self.contract.shrink.put(
            index: self.index,
            target: self.target,
            ElasticElasticsearchContracts3.Shrink.RequestValues.PutQuery(masterTimeout: masterTimeout, timeout: timeout, waitForActiveShards: waitForActiveShards),
            ElasticElasticsearchContracts3.Shrink.RequestValues.Put(aliases: aliases, settings: settings)
        )
    }
}
