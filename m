Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002820;
	b=p2Bna28cmHpknR7y6fvEAYbjdzL0oJsiyHYF8qPe5tttR+lhwUEEhzVPoedIFxpKP9jw
	 XdD2Q56pQMFdPUDdAioBP1Y1fUmBRBtwM6Aj/O6sU7RS6waOo1SXEbHv+S7IVIlp7o2yO
	 KsHKca7BhFoAm+iLKjEqyg22TqPhMmRTVPaeeOrTmzVT2uevV6Nmy+dUabK+uSE7MZUUe
	 N26VpXw1gLavH4arWkpvceMJiFvXwZcEPNJIpASfIaX5d7mQyAyUWk1sgU01ulcar8RH8
	 CizoXikKFIgxXgl28pBIscYLASDGL+R8x/OndTJSjLL3bsLFXLvn+PTfy1A7nErn9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002820;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=AkWUtcFXa6iJn1KIIPVFhCLgufAheJhVwVBj7pZC+1c=;
	b=VUXasRLYllrLWEh13csZb8JVJLEO4iTFRLxIPRE3RnrBUHuUminOHkca8uECW0FGBRSv
	 x8s4oBg09vHOtBJJBRbZUjX/+BgkI1kuJ0tAcaQeLslZeiPpJCUrqcrbO2PS1oaM3uvvX
	 vWVJ9+OsrAyfob36xARIi+4PWqsdqTisnVGKyFZSZynasVblhMHs5X8zvpGfCa9E6CQge
	 6HVmCtiuD8N8ojQPCrXMgxf3LvMOrcz+8T75HLERLh/WMi52LdD0EeDqO2IWw9dYTJvlq
	 PyhyYPJgrU8Y/cGNoYYhotGwxyZYIhKn1KbD14wmJatvMh3ylJL2W1vXytvvLjSAUgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=i2labs.ca;
	spf=pass smtp.mailfrom=i2labs.ca;
	dkim=pass header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=O+0e5L3J;
	arc=none smtp.remote-ip=104.207.68.11
Received: from out-93wp-a11.jellyfish.systems (out-93wp-a11.jellyfish.systems [104.207.68.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB6D606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=O+0e5L3J
Received: from G533ZW.lan (d205-250-77-214.bchsia.telus.net [205.250.77.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmD292d5Bz8sWR;
	Fri, 11 Dec 2026 15:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=i2labs.ca;
	s=spacemail; t=1797002803;
	bh=AkWUtcFXa6iJn1KIIPVFhCLgufAheJhVwVBj7pZC+1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=O+0e5L3JjgRvN5zItVETiPIMMvv+bz+qjB5z+5zGzpyXJNtVOcqG44tVga1j7YoqW
	 esdSxA7Trycc5TjVBd6l4wCUACASvbCahhFngTE1vidzRQd4TH1HvKpd1nY16a6qAO
	 iDqF/C3kvFJaPDh2JhlutgQSoPm7u2+dP1KaML00UPWUP20GQTNhFPQa1abXSvley8
	 zo5NyG4GoSPAQj6ZDDm1P+vI0Ow7LZTu4h6bALtR2B0nM2BQaHvpgbnbz6pPMpeHKo
	 CeuI9fSZGmlekOK8ZxtDcjrHloLN9yBzFSa6SqJ3BqABks2+HJjiU7kjqlP5YQj1fI
	 sOOMpLYooNBiA==
From: Nolan Woods <nolan@i2labs.ca>
To: linux-bluetooth@vger.kernel.org
Cc: Nolan Woods <nolan@i2labs.ca>
Subject: [PATCH BlueZ 1/4] input: Fix pending connection leak in auth reply
Date: Fri, 11 Dec 2026 22:25:17 +0700
Message-ID: <20261211152520.12191-2-nolan@i2labs.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211152520.12191-1-nolan@i2labs.ca>
References: <20261211152520.12191-1-nolan@i2labs.ca>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: nolan@i2labs.ca

If the device is neither a known input device nor a sixaxis device when
the authorization reply arrives, auth_callback() returns without
releasing server->confirm or its io channel. Since confirm_event_cb()
refuses every incoming connection while server->confirm is set, all
HID connections on the adapter are then refused with "setup in
progress" until bluetoothd is restarted.

Treat this case as a rejection so the pending connection is shut down
and freed through the existing reject path.

Fixes: fc8f951c077f ("input: Fix check if device is sixaxis in auth_callback")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/input/server.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/profiles/input/server.c b/profiles/input/server.c
index 93c73f8..cf51e16 100644
--- a/profiles/input/server.c
+++ b/profiles/input/server.c
@@ -183,6 +183,7 @@ static void auth_callback(DBusError *derr, void *user_data)
 	struct input_server *server = user_data;
 	struct confirm_data *confirm = server->confirm;
 	GError *err = NULL;
+	char addr[18];
 
 	if (derr) {
 		error("Access denied: %s", derr->message);
@@ -190,8 +191,11 @@ static void auth_callback(DBusError *derr, void *user_data)
 	}
 
 	if (!input_device_exists(&server->src, &confirm->dst) &&
-				!dev_is_sixaxis(&server->src, &confirm->dst))
-		return;
+				!dev_is_sixaxis(&server->src, &confirm->dst)) {
+		ba2str(&confirm->dst, addr);
+		error("Refusing connection from %s: unknown device", addr);
+		goto reject;
+	}
 
 	if (!bt_io_accept(confirm->io, connect_event_cb, server, NULL, &err)) {
 		error("bt_io_accept: %s", err->message);
-- 
2.43.0

