<?php
$envRealtime = parse_ini_file(__DIR__ . '/../.env');
$pusherKey = $envRealtime['PUSHER_APP_KEY'] ?? '20e0b38905faf514c04c';
$pusherCluster = $envRealtime['PUSHER_APP_CLUSTER'] ?? 'ap2';
?>
<script src="https://js.pusher.com/8.4.0/pusher.min.js"></script>
<script>
(function () {
    if (window.__globalRealtimeInitialized) {
        return;
    }
    window.__globalRealtimeInitialized = true;

    var appKey = <?php echo json_encode($pusherKey); ?>;
    var cluster = <?php echo json_encode($pusherCluster); ?>;
    if (!appKey) {
        return;
    }

    var pusher = new Pusher(appKey, {
        cluster: cluster
    });

    var channel = pusher.subscribe('my-channel');
    channel.bind('my-event', function (data) {
        if (!data || !data.message) {
            return;
        }

        if (typeof Swal !== 'undefined') {
            Swal.fire({
                toast: true,
                position: 'top-end',
                icon: 'success',
                title: data.message,
                showConfirmButton: false,
                timer: 1000,
                timerProgressBar: true
            });
        }
    });
})();
</script>
