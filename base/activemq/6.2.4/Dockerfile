FROM eclipse-temurin:17-jre

LABEL maintainer="phithon <root@leavesongs.com>"

ENV ACTIVEMQ_VERSION=6.2.4
ENV ACTIVEMQ=apache-activemq-${ACTIVEMQ_VERSION}
ENV ACTIVEMQ_HOME=/opt/activemq
ENV JAVA_TOOL_OPTIONS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005"

RUN set -ex \
    && mkdir -p "${ACTIVEMQ_HOME}" \
    && curl -fsSL "https://archive.apache.org/dist/activemq/${ACTIVEMQ_VERSION}/${ACTIVEMQ}-bin.tar.gz" \
        | tar xz --strip-components=1 -C "${ACTIVEMQ_HOME}" \
    && grep -q 'uri="ws://0.0.0.0:61614' "${ACTIVEMQ_HOME}/conf/activemq.xml" \
    && sed -i 's/127\.0\.0\.1/0.0.0.0/' "${ACTIVEMQ_HOME}/conf/jetty.xml" \
    && sed -i '/<strict-checking\/>/d' "${ACTIVEMQ_HOME}/conf/jolokia-access.xml"

WORKDIR ${ACTIVEMQ_HOME}

EXPOSE 61616 61614 8161 5005

CMD ["/opt/activemq/bin/activemq", "console"]
