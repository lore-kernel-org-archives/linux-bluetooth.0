Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531644;
	b=GE6KlNFb5DIoRY3rBuFctgpyHiHMc9rsXKMoqGvbjnPrWyDGHflayr2ymqDbDzkGl5oO
	 1s4QTX57d0Ic+MhQTp9UvSePJBr3Bs0/B5ioz69p6PZDKcuF3ikN1suOnx4KFPWK7qBzO
	 t6VTv+3FYCiIdii6HyKa2YXk7zQ/PgDl8xhlwyG5Jkd2B+C+7xJY5q2+8J2rT49R92oBB
	 FyBpHOaYVgVsXsGSx5M6geE/uG5cnfMPrGDhJbRffy3PiLome5LArbaihtT2Z6G9ufnZK
	 67KyhxnawzP+wNBgJbJ07Zp6Cmxll+Kf2UlMiIa0foMz2CN+fjfe55vmqDAfsOPgNmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OJ+XXsBa55jt6RaBubxjgUW3+Si3OqpeyCpMQEhckyk=;
	b=yw/eJHB00T2UKaDbffl7dTwY/0TTTk5lcRn4R7I6Pdq8kXYrzDztuzD1grh+lQdPNITt
	 I/5+yTC1QduSLQ1UrpUOz71ivFvD1i4mE7ZywnZE29JeXB9J9gXLQZl+NfwZDqeSKGOBK
	 VgGeLFZDZngmabRvDP2AurmdLlcaxu6QprtxN99Eg7iq7AGVsew6MoIxRVf9N22F9JPOE
	 8rGc6GAFQJjRmiMvrXejBc+wAJ0pI3BvLA3tEXleYUOQMao+h4HKdSqIIIx/gBMLvm/rz
	 sEPK8QQAPxmZdw3+RDNY7IA+SK+J5xTbwlXVFReLkwIzkYOb+vWsX9BK0CdxTOhgeUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdlaTBMq;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22553606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22553606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdlaTBMq
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1c65634c3so214452e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531643; x=1798136443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OJ+XXsBa55jt6RaBubxjgUW3+Si3OqpeyCpMQEhckyk=;
        b=wdlaTBMqffm8OI+7IgQoU+M3/bNsKJDmb32ouEeyhXBtkUv4Cv0BqBVj23awsxaVa9
         Zej8w5PR/uDqqbZFfSkkG4aHG8jnJ575c2Pa7sjiOCRv2Xv8X4+PxVi/0FEMaf6bJ8eR
         Vuuz+dA1zHaG/3v7vdaT7GHOJnUg47PviWwEkqG+SFT8iFncNT25M9zbovNr9FDCm8cO
         QCGE7Euh570vCzVpOAVBQvNe7nIvstyaJA5+RuZZyDQRcPjuYmDVKUAclbSW7nfsBfaY
         zFGVX88Nr0SUpzHljFDjq7mc26eWbHaAZ4PcvyLrHcHpg4ETVJcm7QXMe5RWI8SIDXt5
         9EVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531643; x=1798136443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OJ+XXsBa55jt6RaBubxjgUW3+Si3OqpeyCpMQEhckyk=;
        b=gGnDrRFBGX39bL4TE1GrfHEL6DFqRBNZi9VlGWDR9QPQIXislh6rypDgLveoUQKdm8
         wIgsdttYRs2YK7/JwqRavdwK7To8w5johAZ317nq3uAb8OfItrl3tKUGCPMxDHbll2X9
         KOiDt0KNof0nJhB2ZzbVKmivtcggrJ7uL1zW6XSJTQQq+WT4pmX45wFmT5JDpkVd6ZK0
         /Nvy90pencEa5O1YvqOYSKBqNgHtZ1vap89OloQT1tF9+TgJG4DVSDTwr2NlNcAaBjYW
         61iQCovzNciXAfqWH3XDCQqWCBw90KoeKSz2JzaMXeeopNIhtUOqJfGk8FRmvO19w1hx
         RS/w==
X-Gm-Message-State: AB4q+uGyzlt0y9tLly8SV/XN3DVQiKyLXFYJXkCRBDMKyHM+CRA/iLYR
	xJGLPkTzaaBVvyqtuLpFgj773fAm8d6k37lKllPtQ49/kyech/cSQXrFUEAn/7rsz18=
X-Gm-Gg: AZFdTZe/SdP1q8GPCeDFNqfL0NAlN2ouHaKeFGHQ+vr9O9wXA1huRl6p7wPVNtcTZR8
	4blCEFCjodimSsibFCB3gDk5NSaBMb5Ak7mcl6zZFPNDVAv6HNr9TLO5FferxDXufndHNZZS4fQ
	1B+7g1GhriDvG+HLejEUziqHyouE13VeYOZegi70LtIWeIr+EYrMlZyMnbQRaZhmUjm2uyF4vlO
	wo1eegVWemLvp2hdC6xIrRoNMYe194+FZiIgvDlE+mXka1M4rgOPiIdxWt1vMRsUeDUSHSXiF8W
	gRmnMPxV/i5dFOih4QDjb0CD9OC6k/Pekz8QxWZYVp4Wjmaoax9ACNMffKdm1hQr2MvzJiTUaiW
	RCxFvnRn1oHVCPOKA+G/NPNmS09MDAYD1QBja4Oaw2cm/1lJCT4hfMyIPwj2Efs4porFJYVJaW+
	EEdvLRw6YyWRppbZQoWrkUMTX1aw3qjvJVmsNM8SEDkkaWoTC3CAM5QOsQGVqXFENNdpZ1QYYfg
	gSEpyIxKbTSdK/anmB5Q4xPF32bZcNeKvV3mL7IQeI0DR0xGKnf6xAZSqjcj+mpJZiIEj8ogjOD
	SdhDjNuG7KpxEor9PYzon64dmbwDGIHRyI8goRemP9JEEnmuEKSasB9CXWj2TsaGeEvv7QdlW4N
	kLEp+fX5yetjXFs7uEHsG4rhV0QfYZCQP2KSO6bT1m7SJiQvpLydd/0i+d8s1fOX6zmfItAIz+O
	a1
X-Received: by 2002:a05:6122:e250:b0:5f0:26ea:1391 with SMTP id 71dfb90a1353d-5f1bfba9703mr1628255e0c.18.1797531643096;
        Thu, 17 Dec 2026 10:20:43 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.42
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:42 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 03/10] doc/functional-a2dp: Document AVRCP during SBC streaming
Date: Thu, 17 Dec 2026 13:20:26 -0500
Message-ID: <20261217182033.965384-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe the player and transport states expected when pausing
and resuming playback from the sink.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-a2dp.rst | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/doc/functional-a2dp.rst b/doc/functional-a2dp.rst
index 59e3854b27fa..a5cecca79ade 100644
--- a/doc/functional-a2dp.rst
+++ b/doc/functional-a2dp.rst
@@ -98,6 +98,21 @@ test_a2dp_transport_acquire
 :Notes: Acquiring on the source side starts the stream, so the
 	peripheral does not have to acquire its own transport.
 
+test_a2dp_avrcp_play_pause
+--------------------------
+
+:Setup: Run `mpris-proxy` and a controllable MPRIS player on the source
+	before connecting. Acquire as in test_a2dp_transport_acquire. Wait
+	for the player to appear on the sink.
+
+:Steps: On the sink issue ``player.play``, ``player.pause`` and
+	``player.play`` again. After each command check the player status
+	on the sink and run ``transport.show <transport>`` on the source.
+
+:Expected: The source player receives Play, Pause and Play in order.
+	The sink reports ``playing``, ``paused`` and ``playing``. The SBC
+	transport held by `bluetoothctl` stays active throughout.
+
 test_a2dp_disconnect_during_setconf[accept|reject]
 --------------------------------------------------
 
-- 
2.56.1

