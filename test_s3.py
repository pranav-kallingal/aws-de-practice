import boto3

s3 = boto3.client(
    's3',
    aws_access_key_id='YOUR_ACCESS_KEY_ID',
    aws_secret_access_key='YOUR_SECRET_ACCESS_KEY',
    region_name='ap-south-1'
)

response = s3.list_objects_v2(Bucket='pranav-de-titanic-pipeline')

for obj in response['Contents']:
    print(f"File: {obj['Key']} | Size: {obj['Size']} bytes")

import pandas as pd
import io

obj = s3.get_object(Bucket='pranav-de-titanic-pipeline', Key='titanic.csv')
df = pd.read_csv(io.BytesIO(obj['Body'].read()))
print(f"Rows: {len(df)}")
print(df.head(3))
