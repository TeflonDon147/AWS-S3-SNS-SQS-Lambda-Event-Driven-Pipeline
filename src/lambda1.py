
import logging
import os
import json

logger = logging.getLogger()
logger.setLevel(os.environ.get("LOG_LEVEL", "INFO").upper())


def lambda_handler(event, context):

    logger.info("Welcome to Teflon World!")
    logger.info("Lambda function started")
    logger.info("AWS Region: %s", os.environ.get("AWS_REGION"))
    logger.info("Function name: %s", context.function_name)

    records = event.get("Records", [])

    logger.info("Number of SQS messages received: %s", len(records))

    for record in records:
        try:
            # Extract message from SQS
            message_body = record["body"]

            # Parse the JSON message
            message = json.loads(message_body)

            logger.info("Successfully received SQS message:")
            logger.info("%s", json.dumps(message, indent=2))

        except (KeyError, json.JSONDecodeError):
            logger.exception("Failed to process SQS message")
            raise

    logger.info("Lambda execution completed successfully")

    return {}
