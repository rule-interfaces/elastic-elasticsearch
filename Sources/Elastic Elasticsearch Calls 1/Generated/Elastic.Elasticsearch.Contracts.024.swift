public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Cat {
    public struct Ml: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var ml: Elastic.Elasticsearch.Path.Cat.Ml { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public struct DataFrame: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public var dataFrame: Elastic.Elasticsearch.Path.Cat.Ml.DataFrame { .init(contract: contract) }
}
