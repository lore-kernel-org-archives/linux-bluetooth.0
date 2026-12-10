Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937137;
	b=0XjvMZQga5APJDih+UsnQrQb3Q2fpoPA9DYo5t1qN8hRIru/0otwLZcM5kQi1z0tz6UL
	 cvP//RdMOD7syBYO2ckkfOg4yeJIlxOayfvKmy7Xh/8yV2i9WOy5PLa9ijcS4ZDS4E7Yg
	 dTbIyQg+yxWaU4g+k6e57OZgDwFLS1ztySGLViWh6Wa2eQmx0q9/ZerRFVx5Zn/d+LqBF
	 dymhX1PJNR0M+qN4S1mfaFAlx+d4zRwVnvkWUNXSbI6ShHhK7N4bmSECzD+lQ01D9Rsjg
	 gKjgGHvzHfFWWaGHweFZ1Xj6aNQ8qFpoN/sHdgc6kuQwM9k3vFZHLc+pBLqU1DD9z0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
	b=IopBZ2a1PTmNgAnMFaEBjFBYezob80dxLN+PVutDbsfQs0GqbK0ox/WR6SCPeTYUCmYc
	 WzdDTzgxbbRwb/VIf02sUJOYE6IDTgJQUIrx0kEAQQbYmTIcGtIDZuIy/dkLRnT9jPEqD
	 gzBWB4xnDaqk8IpbLzVNvji31oJgDUVI85BC8EodDBlDM/2bF2oepexSA7fEeqN29swbC
	 gJX+3Q+02kXnelgKkcVx6Gj2PT9bVTtnnYRrU/5TUC+PoHCjITVLqECpt6p3d7M16G7DA
	 VUaAOo/kyDUep3K7YjnTo1wqIXumTUKBLXguVaZ8UYOqNO9Bi2tZYzlKGvuZphzGBOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSY357iQ;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BEA606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BEA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSY357iQ
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f03f54a003so155486e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937136; x=1797541936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
        b=uSY357iQZ9IPzP2x7S+8yhEUXYyc4PY1M3yxqQLz/Gq6hQS+1Y5SkuHjpim2Vd0Sas
         H2HvxQcnLwJp8xAFaxab4pK29qFqZ0lqF28r9EEhUiU9f0imIRhig/Fj0RkrvYfyKBXF
         aMs2URtq1mEca7dXD2xahduhIQ6aRc86DlHCxqBMjIGaIv3htN3Mwzgo6cpS/GACSzkO
         pERZImq0Gexp4fn72PULM+OQ6RWWWC4PLZ1ajKSjFIWBC452Z4ugDCRG1y+DjEVVIooP
         Krd1PN6f50jpwmNOY2HLme4TbNHx9WBVLmtGzWbq0D+/LG0eeZbL3411CaumGgrboicI
         k+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937136; x=1797541936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
        b=dBwrJcVetkmS/+u18LMaRXn8dZ7fVRGSDBO2rCZvLFIJJ2wcVRv5BYs3kZo/1w9l66
         JeeYcvUUKri/GBjSJWlMREPTWNQhhs3we91+6zithmt46xgwpWdzTG++RruOOMRDDcsC
         phejm9K8LbATyvqIPCZ0x9sOP3Vwebje+e13kF8iBIHNTYgOvO5pu5OKD8MOH4E1M4jy
         f06jYS57iwlsMSSx058LgjSifPlrzpFEpL+Odmfzy7+CKppG/frulOwd0dbceoKoZmfP
         xlaxLOfVPbxrQ9YDx7HaW2lfLizBPZ5cZ2O49TXanPzYAtLmPPZVT5JpGSupL7XqMQ2P
         up0w==
X-Gm-Message-State: AB4q+uEe9qgJN9a5/koYxC5IhzZrhAcZuPRSCqFam1m8kAa7Fd/EWmUM
	9hg9fRDMZ6WamxSQ1Cw83DPrdzaqmXn200b00vzlsjPnOXzw5Hdz4BVclWL3c4AP
X-Gm-Gg: AZFdTZdwB0Xq5/l/xLjNUvJAu+GzgXuRZrM5ZLV1T6/sskgjuZAH4APxulHbS48V179
	CRt1zUrADqELbobVyWnYaBP1y3o7zfKptxm0818pcaMvdbkimw8aX8pluaea27u0Gzk61/ARjnO
	9XRhacbIm6VmVDQxWVXKawcyvttQ7VcvytNeTnAoZ3SIUulhHtlQkr83njOyR4p5CBbdiWZUfMo
	Q24be6+jASSDQ7v2GuN9NGo7jLYCoi/havLRzUkZggn1lvYOYXCmWmpPhzVrJaOjhKlqbA4GCOL
	dy0Q716UHNydzB1E4woGvuf4ctAwY48sL5wnrJrMwuTsq106pcE8H95iR2NFnR7maUxAJWdcAqm
	i4tIEowDTk29WYOHpyUVNPSEWkpGbE8qih52WUWgHl8qJbY9NSVgIUdhXAZMvRCl8BEomV29jw7
	L5IIx6zf8a0pRoeJjIuT/cp23n2UoTTxe/JvtapFUkWRsNiP39RDeBe5YHJyccq3TF0MXOaypp8
	bx9FqAS+yacuz8cCpYaExgGYxAvCyw22I2D0qYMaY2s5OCgYZa7p6vFGNWPecikYgXzaWKRA7rZ
	TlIFk2hxl/ILOw5ortT3449cYbe6CBNkrHjj8mMqFLoO4hkOZSKBlcLmvpqXLXmz8a1EKhxorGp
	cNHoxOQI6QUgQKF/3XeYNNvykgm/X4nRV6NS98QjgEPEOmFLloRe1D55lw1DwMJvt7lZhAh9tYl
	Nt
X-Received: by 2002:a05:6122:1d4a:b0:5f0:3fbf:c28b with SMTP id 71dfb90a1353d-5f0675ff960mr655129e0c.9.1796937136468;
        Thu, 10 Dec 2026 13:12:16 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:16 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 22/39] doc/functional-a2dp: Document A2DP with inquiry and HoG test cases
Date: Thu, 10 Dec 2026 16:11:30 -0500
Message-ID: <20261210211148.3821870-23-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

Describe an A2DP stream running while the source inquires for a third
host, and while it pairs with and receives reports from a HoG device.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-a2dp.rst | 45 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/doc/functional-a2dp.rst b/doc/functional-a2dp.rst
index c86367d99c17..ee56c9ce832a 100644
--- a/doc/functional-a2dp.rst
+++ b/doc/functional-a2dp.rst
@@ -202,3 +202,48 @@ test_a2dp_open_collision
 	The policy plugin only retries A2DP for devices which also have
 	AVRCP, which is why `bluetoothd` on host1 is left with its AVRCP
 	records.
+
+test_a2dp_inquiry
+-----------------
+
+:Setup: As in `SETUP`_, with a third host running `bluetoothctl` with
+	``client/scripts/gap-discoverable.bt``, see **functional-gap(7)**.
+
+:Steps:
+	1. Pair, connect and acquire the transport, as in
+	   test_a2dp_transport_acquire.
+	2. Central: ``scan bredr``, while streaming.
+	3. Central: ``scan off``, then ``transport.show <transport>``.
+
+:Expected:
+	1. The transport moves to ``State: active``.
+	2. ``Device <host2 bdaddr>`` is reported.
+	3. The transport is still ``State: active``.
+
+test_a2dp_hog
+-------------
+
+:Setup: As in `SETUP`_, with the central also running `bluetoothd` with
+	``ExportClaimedServices = read-write``, and a third host running
+	`bluetoothctl` with ``client/scripts/hog-device.bt`` and
+	``ControllerMode = le``, see **functional-hog(7)**.
+
+:Steps:
+	1. Pair, connect and acquire the transport, as in
+	   test_a2dp_transport_acquire.
+	2. Central: ``agent NoInputNoOutput`` and ``default-agent``, then
+	   ``scan on`` and ``pair <host2 bdaddr>`` once found, while
+	   streaming.
+	3. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
+	4. host2 notifies the keyboard reports of test_hog[no-sci].
+	5. Central: ``transport.show <transport>``.
+
+:Expected:
+	1. The transport moves to ``State: active``.
+	2. ``Pairing successful`` and ``ServicesResolved: yes``.
+	3. ``Notify started``.
+	4. Each report is notified to the central, in order.
+	5. The transport is still ``State: active``.
+
+:Notes: Checks a HID device can be discovered, paired and used over LE
+	while an A2DP stream runs over BR/EDR.
-- 
2.56.1

