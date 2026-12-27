public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermvectorsFilter: Hashable, Sendable, JSON.Coded {
        public var maxDocFreq: Int64?
        public var maxNumTerms: Int64?
        public var maxTermFreq: Int64?
        public var maxWordLength: Int64?
        public var minDocFreq: Int64?
        public var minTermFreq: Int64?
        public var minWordLength: Int64?

        public init(
            maxDocFreq: Int64? = nil,
            maxNumTerms: Int64? = nil,
            maxTermFreq: Int64? = nil,
            maxWordLength: Int64? = nil,
            minDocFreq: Int64? = nil,
            minTermFreq: Int64? = nil,
            minWordLength: Int64? = nil
        ) {
            self.maxDocFreq = maxDocFreq
            self.maxNumTerms = maxNumTerms
            self.maxTermFreq = maxTermFreq
            self.maxWordLength = maxWordLength
            self.minDocFreq = minDocFreq
            self.minTermFreq = minTermFreq
            self.minWordLength = minWordLength
        }
    }
}
