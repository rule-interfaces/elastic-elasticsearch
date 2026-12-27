public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Resolve {
    public struct Index: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Resolve {
    public var index: Elastic.Elasticsearch.Path.Resolve.Index { .init(contract: contract) }
}
