/**
 * Format tanggal Indonesia
 * Senin, 12 Jan 2025
 */
function formatTanggalIndo(dateStr) {
    if (!dateStr) return '-';

    const date = new Date(dateStr);
    if (isNaN(date)) return '-';

    return date.toLocaleDateString('id-ID', {
        weekday: 'long',
        day: '2-digit',
        month: 'short',
        year: 'numeric'
    });
}

/**
 * Format waktu Indonesia
 * 07:15 WIB
 */
function formatWaktuIndo(timeStr) {
    if (!timeStr) return '-';

    // support "07:15" atau "07:15:00"
    const [h, m] = timeStr.split(':');
    if (!h || !m) return '-';

    return `${h.padStart(2, '0')}:${m.padStart(2, '0')} WIB`;
}

/**
 * Format tanggal + waktu
 * Senin, 12 Jan 2025 • 07:15 WIB
 */
function formatTanggalWaktuIndo(dateStr, timeStr) {
    if (!dateStr && !timeStr) return '-';

    const tanggal = dateStr ? formatTanggalIndo(dateStr) : '';
    const waktu = timeStr ? formatWaktuIndo(timeStr) : '';

    if (tanggal && waktu) return `${tanggal} • ${waktu}`;
    return tanggal || waktu;
}


/* =========================
   FORMAT RENTANG TANGGAL (HARI LIBUR)
========================= */
function formatRentangTanggalIndo(startDate, endDate) {
    if (!startDate) return "-";

    const start = new Date(startDate);
    const end = endDate ? new Date(endDate) : start;

    const sameDay =
        start.getFullYear() === end.getFullYear() &&
        start.getMonth() === end.getMonth() &&
        start.getDate() === end.getDate();

    // 1 hari
    if (sameDay) {
        return start.toLocaleDateString("id-ID", {
            day: "2-digit",
            month: "long",
            year: "numeric",
        });
    }

    // Bulan & tahun sama
    if (
        start.getFullYear() === end.getFullYear() &&
        start.getMonth() === end.getMonth()
    ) {
        return `${String(start.getDate()).padStart(2, "0")}–${String(
            end.getDate()
        ).padStart(2, "0")} ${start.toLocaleDateString("id-ID", {
            month: "long",
            year: "numeric",
        })}`;
    }

    // Tahun sama, bulan berbeda
    if (start.getFullYear() === end.getFullYear()) {
        return `${start.toLocaleDateString("id-ID", {
            day: "2-digit",
            month: "long",
        })} – ${end.toLocaleDateString("id-ID", {
            day: "2-digit",
            month: "long",
            year: "numeric",
        })}`;
    }

    // Tahun berbeda
    return `${start.toLocaleDateString("id-ID", {
        day: "2-digit",
        month: "long",
        year: "numeric",
    })} – ${end.toLocaleDateString("id-ID", {
        day: "2-digit",
        month: "long",
        year: "numeric",
    })}`;
}

function formatHariLibur({ startDate, endDate }) {
    return formatRentangTanggalIndo(startDate, endDate);
}