<?php
require_once __DIR__ . '/../vendor/autoload.php';

function getPusherClient(): ?Pusher\Pusher
{
    static $client = null;
    static $initialized = false;

    if ($initialized) {
        return $client;
    }

    $initialized = true;
    $env = parse_ini_file(__DIR__ . '/../.env');
    if ($env === false) {
        return null;
    }

    $appKey = $env['PUSHER_APP_KEY'] ?? '20e0b38905faf514c04c';
    $appSecret = $env['PUSHER_APP_SECRET'] ?? '008ff5ee0f74fab9e344';
    $appId = $env['PUSHER_APP_ID'] ?? '2143385';
    $cluster = $env['PUSHER_APP_CLUSTER'] ?? 'ap2';

    if ($appKey === '' || $appSecret === '' || $appId === '' || $cluster === '') {
        return null;
    }

    try {
        $client = new Pusher\Pusher(
            $appKey,
            $appSecret,
            $appId,
            array(
                'cluster' => $cluster,
                'useTLS' => true
            )
        );
    } catch (Throwable $e) {
        $client = null;
    }

    return $client;
}

function triggerSystemEvent(string $entity, string $action, string $message): void
{
    $pusher = getPusherClient();
    if ($pusher === null) {
        return;
    }

    try {
        $payload = array(
            'entity' => $entity,
            'action' => $action,
            'message' => $message
        );

        $pusher->trigger('my-channel', 'my-event', $payload);
        $pusher->trigger('my-channel', $entity . '-event', $payload);
    } catch (Throwable $e) {
        // Intentionally ignore realtime delivery errors to avoid blocking CRUD.
    }
}
