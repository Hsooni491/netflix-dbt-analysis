
    
    

select
    relevance_score as unique_field,
    count(*) as n_records

from MOVIELENS.DEV.fct_genome_scores
where relevance_score is not null
group by relevance_score
having count(*) > 1


