params.input = params.input ?: 'out/merged.vcf.gz'
params.pgs_id = params.pgs_id ?: ''
params.build  = params.build  ?: 'GRCh37'
params.outdir = params.outdir ?: 'out/pgs'

process RUN_PGS {
  container 'ghcr.io/pgscatalog/pgsc_calc:latest'
  publishDir "${params.outdir}", mode: 'copy'
  input:
    path vcf from file(params.input)
  """
  pgsc_calc --input $vcf --pgs_id ${params.pgs_id} --build ${params.build} --outdir ${params.outdir}
  """
}
workflow { RUN_PGS() }
