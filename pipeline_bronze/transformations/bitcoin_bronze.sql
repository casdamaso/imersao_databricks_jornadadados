CREATE OR REFRESH STREAMING LIVE TABLE bitcoin
TBLPROPERTIES ("qualiyty" = "bronze") -- metandata opcional para indicar a camada

-- lê os arquivos json na pasta ray usando cloud_files(auto_loader)
SELECT 
      *
FROM cloud_files(
  '/Volumes/lakehouse/raw_public/coinbase/coinbase/bitcoin_spot/', -- caminho de origem
  'json', -- formato do arquivo
  map(
    'cloudFiles.includeExistingFiles', 'false',
    'cloudFiles.inferColumnTypes', 'true',
    'cloudfiles.schemaevolutionMode', 'addNewColumns'
  )
);

