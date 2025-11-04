FROM python:3.9.25-slim

ARG USER_ID=5454
ARG GROUP_ID=5454
ARG USERNAME=flaskuser

EXPOSE 5000
WORKDIR /app

COPY requirements.txt .

RUN groupadd -g ${GROUP_ID} ${USERNAME} && \
    useradd --uid ${USER_ID} --gid ${GROUP_ID} --no-create-home --shell /bin/false ${USERNAME} && \
    pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

COPY --chown=${USER_ID}:${GROUP_ID} . .

USER ${USERNAME}

ENTRYPOINT ["waitress-serve"]
CMD ["--host=0.0.0.0", "--port=5000", "app:app"]