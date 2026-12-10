FROM debian:sid
RUN apt-get update
RUN apt-get install -y sdkmanager meson cmake pkg-config quilt zip libtool python3 git ninja-build openjdk-17-jdk
RUN sdkmanager --install "ndk;27.3.13750724" "platforms;android-34" "build-tools;34.0.0"
RUN yes | sdkmanager --licenses
COPY build.sh /
RUN chown root:root /build.sh
RUN chmod +x /build.sh
CMD ["/build.sh"]
