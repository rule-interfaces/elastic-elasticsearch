public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Fleet {
    public struct GlobalCheckpoints: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Fleet {
    public var globalCheckpoints: Elastic.Elasticsearch.Path.Item.Fleet.GlobalCheckpoints { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Fleet.GlobalCheckpoints {
    public func get(
        waitForAdvance: Bool? = nil,
        waitForIndex: Bool? = nil,
        checkpoints: [Int64]? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Reply.Get {
        try await self.contract.fleet.globalCheckpoints.get(
            index: self.index,
            ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Request.GetQuery(waitForAdvance: waitForAdvance, waitForIndex: waitForIndex, checkpoints: checkpoints, timeout: timeout)
        )
    }
}
