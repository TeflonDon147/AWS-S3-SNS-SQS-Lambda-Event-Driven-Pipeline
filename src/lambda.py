
import logging
import json
import os

logger = logging.getLogger()
logger.setLevel(os.environ.get("LOG_LEVEL", "INFO").upper())


def lambda_handler(event, context):

    logger.info("Welcome to Teflon World!")
    logger.info("Lambda triggered by SQS")

    records = event.get("Records", [])

    logger.info("Number of SQS messages: %s", len(records))

    for record in records:

        body = record.get("body", "")

        logger.info("RAW SQS BODY: %r", body)

        try:
            # Attempt to decode the message as JSON
            content = json.loads(body)

            logger.info("MESSAGE TYPE: JSON")
            logger.info("JSON CONTENT: %s", content)

            # Check for an S3 notification
            if isinstance(content, dict) and "Records" in content:

                for s3_record in content["Records"]:

                    event_name = s3_record.get("eventName")
                    bucket_name = s3_record["s3"]["bucket"]["name"]
                    object_key = s3_record["s3"]["object"]["key"]

                    logger.info("S3 EVENT: %s", event_name)
                    logger.info("BUCKET: %s", bucket_name)
                    logger.info("OBJECT: %s", object_key)

        except json.JSONDecodeError:

            # Accept the message as ordinary text
            logger.info("MESSAGE TYPE: PLAIN TEXT")
            logger.info("TEXT CONTENT: %s", body)

    return {}
