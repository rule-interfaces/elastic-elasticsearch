public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item {
    public struct BlockStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let block: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public func block(_ block: String) -> Elastic.Elasticsearch.Path.Item.BlockStep { .init(contract: contract, index: index, block: block) }
}

extension Elastic.Elasticsearch.Path.Item.BlockStep {
    public func replace(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Block.Reply.Replace {
        try await self.contract.block.replace(
            index: self.index,
            block: self.block,
            ElasticElasticsearchContracts3.Block.Request.ReplaceQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout,
                timeout: timeout
            )
        )
    }

    public func delete(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Block.Reply.Delete {
        try await self.contract.block.delete(
            index: self.index,
            block: self.block,
            ElasticElasticsearchContracts3.Block.Request.DeleteQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout,
                timeout: timeout
            )
        )
    }
}
