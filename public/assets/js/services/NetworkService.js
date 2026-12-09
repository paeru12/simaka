class NetworkService {

    static ip = null;
    static ipPromise = null;

    /**
     * Mengambil IP LAN.
     * Jika sudah pernah didapat maka langsung return cache.
     */
    static async getLocalIP() {

        // sudah ada cache
        if (this.ip) {
            return this.ip;
        }

        // masih proses pencarian
        if (this.ipPromise) {
            return this.ipPromise;
        }

        this.ipPromise = new Promise((resolve) => {

            const pc = new RTCPeerConnection({
                iceServers: []
            });

            pc.createDataChannel("");

            pc.createOffer()
                .then(offer => pc.setLocalDescription(offer))
                .catch(() => {
                    resolve(null);
                });

            pc.onicecandidate = (event) => {

                // selesai scan ICE
                if (!event.candidate) {

                    pc.close();

                    const ip = this.ip;

                    this.ipPromise = null;

                    resolve(ip);

                    return;
                }

                const candidate = event.candidate.candidate;

                const match = candidate.match(
                    /([0-9]{1,3}(\.[0-9]{1,3}){3})/
                );

                if (match) {

                    this.ip = match[1];

                    pc.close();

                    const ip = this.ip;

                    this.ipPromise = null;

                    resolve(ip);
                }

            };

        });

        return this.ipPromise;
    }

    /**
     * Menghapus cache
     */
    static clearCache() {
        this.ip = null;
        this.ipPromise = null;
    }

    /**
     * Cek apakah IP sudah siap
     */
    static isReady() {
        return this.ip !== null;
    }

    /**
     * Ambil cache tanpa request ulang
     */
    static getCachedIP() {
        return this.ip;
    }
}

window.NetworkService = NetworkService;