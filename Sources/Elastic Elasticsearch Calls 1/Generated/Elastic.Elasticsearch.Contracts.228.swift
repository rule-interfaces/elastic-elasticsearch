public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest.Processor {
    public struct Grok: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest.Processor {
    public var grok: Elastic.Elasticsearch.Path.Ingest.Processor.Grok { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ingest.Processor.Grok {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Processor.Grok.Reply.Get { try await self.contract.ingest.processor.grok.get() }
}
