<?php
$envRealtime = parse_ini_file(__DIR__ . '/../.env');
$pusherKey = $envRealtime['PUSHER_APP_KEY'] ?? '20e0b38905faf514c04c';
$pusherCluster = $envRealtime['PUSHER_APP_CLUSTER'] ?? 'ap2';
$realtimeEntity = $realtimeEntity ?? '';
$realtimeFetchUrl = $realtimeFetchUrl ?? '';
?>
<script src="https://js.pusher.com/8.4.0/pusher.min.js"></script>
<script>
(function () {
    var appKey = <?php echo json_encode($pusherKey); ?>;
    var cluster = <?php echo json_encode($pusherCluster); ?>;
    var expectedEntity = <?php echo json_encode($realtimeEntity); ?>;
    var fetchUrl = <?php echo json_encode($realtimeFetchUrl); ?>;

    if (!appKey || !expectedEntity) {
        return;
    }

    var pusher = new Pusher(appKey, {
        cluster: cluster
    });

    var channel = pusher.subscribe('my-channel');
    function handleRealtime(data) {
        if (!data) {
            return;
        }

        var isMatch = expectedEntity === '*';
        if (!isMatch && Array.isArray(expectedEntity)) {
            isMatch = expectedEntity.indexOf(data.entity) !== -1;
        }
        if (!isMatch && typeof expectedEntity === 'string') {
            isMatch = data.entity === expectedEntity;
        }
        if (!isMatch) {
            return;
        }

        if (!fetchUrl) {
            return;
        }

        var tbody = document.getElementById('on-load');
        if (!tbody) {
            return;
        }

        fetch(fetchUrl, { cache: 'no-store' })
            .then(function (response) { return response.text(); })
            .then(function (html) {
                tbody.innerHTML = html;
            })
            .catch(function () {});
    }

    channel.bind('my-event', handleRealtime);
    if (typeof expectedEntity === 'string' && expectedEntity) {
        channel.bind(expectedEntity + '-event', handleRealtime);
    }
})();
</script>
