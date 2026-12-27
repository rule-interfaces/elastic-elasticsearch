public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml {
    public struct DataFrame: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var dataFrame: Elastic.Elasticsearch.Path.Ml.DataFrame { .init(contract: contract) }
}
